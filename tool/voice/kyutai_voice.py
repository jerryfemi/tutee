# /// script
# requires-python = ">=3.10,<3.14"
# dependencies = ["moshi==0.2.13", "soundfile==0.13.1"]
# ///
"""Says lines in French with Kyutai TTS, a free voice model that runs here.

record_lines.dart starts it. It reads one JSON object from stdin:
  {"voice": ..., "model": ..., "expression": 0.8, "take": 1,
   "lines": [...], "out": folder}
and saves 0.wav, 1.wav and so on in that folder.

The first run downloads the model, about 4 GB. No key and no daily limit.
"""

import json
import sys

import numpy as np
import soundfile
import torch
from moshi.models.loaders import CheckpointInfo
from moshi.models.tts import TTSModel

# More at once is faster but needs more memory: 12 fit in 15 GB.
MOST_TOGETHER = 12

# How closely the model keeps to the voice. The makers' own setting.
LIKENESS = 2.0

# More loud noise than this after the last word is a clank, not an "s".
MOST_NOISE_SECONDS = 0.23

# Kept after the last word, so its ending isn't cut. save_mp3.dart trims it.
TAIL_SECONDS = 0.25

# The model sometimes adds a clank after the last word. It is much quieter than
# the voice, comes after a pause, and lasts longer than a final "t" or "k".
QUIETER = 0.25
PAUSE_SECONDS = 0.15
STEP_SECONDS = 0.02


def without_clank(samples, rate):
    """The line without any noise after its last word."""
    step = int(STEP_SECONDS * rate)
    steps = samples[: len(samples) // step * step].reshape(-1, step)
    loud = np.sqrt((steps**2).mean(axis=1))
    voice = np.flatnonzero(loud > loud.max() * QUIETER)[-1]
    # The voice may still fade out. The line ends at the first quiet step.
    quiet = np.flatnonzero(loud[voice:] < loud.max() * 0.03)
    if not len(quiet):
        return samples
    end = voice + quiet[0]
    noisy = np.flatnonzero(loud[end:] >= loud.max() * 0.03)
    pause = int(PAUSE_SECONDS / STEP_SECONDS)
    if not len(noisy) or (noisy[0] < pause and len(noisy) < pause):
        return samples
    return samples[: end * step]


def without_noise(samples, rate):
    """The line without the rumble under the voice and the breath around words.

    After each sound the breath fades out quickly, to near silence. Levels are in dB below the loudest moment of the line.
    """
    margin = np.zeros(rate // 5)
    line = np.concatenate([margin, samples, margin])

    # Nothing in his voice is this low, so it is only rumble.
    waves = np.fft.rfft(line)
    pitch = np.fft.rfftfreq(len(line), 1 / rate)
    line = np.fft.irfft(waves * np.clip((pitch - 50) / 30, 0, 1), len(line))

    # How loud and how bright the sound is, every 10 ms.
    step = rate // 100
    count = len(line) // step - 1
    parts = np.stack([line[i * step : (i + 2) * step] for i in range(count)])
    loud = 20 * np.log10(np.sqrt((parts**2).mean(axis=1)) + 1e-7)
    loud -= loud.max()
    power = np.abs(np.fft.rfft(parts * np.hanning(2 * step), axis=1)) ** 2
    power += 1e-12
    tones = np.fft.rfftfreq(2 * step, 1 / rate)
    bright = (power * tones).sum(axis=1) / power.sum(axis=1)

    # Vowels are loud, "s" and "f" are bright, and a fading voice is dark.
    # Breath is quiet and in between.
    speech = (
        (loud > -22)
        | ((loud > -38) & (bright > 4200))
        | ((loud > -34) & (bright < 700))
    )
    # Quieter by this many dB: 40 is near silence.
    softer = np.full(count, 40.0)

    def let_through(first, after, whole, slope):
        """Keeps [whole] steps after [first], then fades by [slope] dB a step."""
        for i in range(first, min(count, first + after)):
            softer[i] = min(softer[i], max(0, i - first - whole) * slope)

    last = -100
    for i in range(count):
        if speech[i]:
            # A "k", "p" or "t" that starts a word is a soft puff of up to
            # 80 ms before the vowel.
            first = i
            while first > max(0, i - 8) and loud[first - 1] > -36:
                first -= 1
            softer[max(0, min(first - 1, i - 3)) : i + 1] = 0
            let_through(i, 14, 4, 4)
            last = i
        elif (
            loud[i] > -34
            and i - last <= 22
            and loud[max(0, i - 3) : i].min(initial=0) < loud[i] - 14
        ):
            # The small burst that ends a "t", "k" or "p".
            softer[max(0, i - 1) : i + 1] = 0
            let_through(i, 10, 3, 5)

    # Smoothed over 50 ms, so nothing clicks.
    softer = np.convolve(np.pad(softer, 2, "edge"), np.ones(5) / 5, "valid")
    times = np.arange(1, count + 1) * step
    softer_now = np.interp(np.arange(len(line)), times, softer)
    line *= 10 ** (-softer_now / 20)
    kept = np.flatnonzero(softer < 30)
    return line[kept[0] * step : (kept[-1] + 3) * step]


def loud_noise_after_voice(samples, rate):
    """Seconds of loud noise after the last sound his voice makes.

    The model sometimes adds a burst of noise right after the last word, as
    loud as the word itself. A final "s" is noise too, but shorter.
    """
    step, size = rate // 200, rate // 33
    count = (len(samples) - size) // step
    window = np.hanning(size)
    # How much a window alone resembles its shifted self, to compare with.
    alone = np.fft.irfft(np.abs(np.fft.rfft(window, 2048)) ** 2)
    shortest, longest = rate // 400, rate // 73  # 73 to 400 Hz
    loud = np.full(count, -100.0)
    hum = np.zeros(count)
    deep = np.zeros(count)
    low = np.fft.rfftfreq(2048, 1 / rate) < 900
    for i in range(count):
        part = samples[i * step : i * step + size]
        part = part - part.mean()
        loud[i] = 10 * np.log10((part**2).mean() + 1e-10)
        power = np.abs(np.fft.rfft(part * window, 2048)) ** 2
        deep[i] = power[low].sum() / (power.sum() + 1e-12)
        same = np.fft.irfft(power)
        repeats = same[shortest:longest] / alone[shortest:longest]
        hum[i] = (repeats * alone[0] / (same[0] + 1e-12)).max()
    loud -= loud.max()
    voice = (hum > 0.7) & (loud > -34) & (deep > 0.2)
    # Noise can pass for a voice, but not for 40 ms in a row.
    steady = np.flatnonzero(np.convolve(voice, np.ones(8), "valid") == 8)
    if not len(steady):
        return len(samples) / rate
    after = loud[steady[-1] + 11 :]
    return (after > -24).sum() * step / rate


def say(tts, voice, lines):
    """The sound of each line, without noise."""
    for samples, rate in say_raw(tts, voice, lines):
        yield without_noise(samples, rate), rate


def say_raw(tts, voice, lines):
    """The sound of each line as the model says it, without a clank after it."""
    scripts = [tts.prepare_script([line], padding_between=1) for line in lines]
    result = tts.generate(scripts, [voice] * len(lines))
    with tts.mimi.streaming(len(lines)), torch.no_grad():
        # Below zero marks a line that is already over.
        parts = [
            tts.mimi.decode(frame[:, 1:].clamp(min=0)).cpu().numpy()
            for frame in result.frames[tts.delay_steps :]
        ]
    sound = np.concatenate(parts, axis=-1)[:, 0]
    rate = tts.mimi.sample_rate
    for line, samples, end in zip(lines, sound, result.end_steps):
        if end is None:
            sys.exit(f'No end found for "{line}". Run it again.')
        seconds = (end + 1) / tts.mimi.frame_rate + TAIL_SECONDS
        line_sound = np.clip(samples[: int(seconds * rate)], -1, 1)
        yield without_clank(line_sound, rate), rate


def load_voice(job):
    """The model and the voice that [job] asks for."""
    device = "cuda" if torch.cuda.is_available() else "cpu"
    tts = TTSModel.from_checkpoint_info(
        CheckpointInfo.from_hf_repo(job["model"]),
        n_q=32,
        temp=job["expression"],
        device=device,
        dtype=torch.bfloat16 if device == "cuda" else torch.float32,
    )
    voice = tts.make_condition_attributes(
        [tts.get_voice_path(job["voice"])], cfg_coef=LIKENESS
    )
    return tts, voice


def main():
    job = json.load(sys.stdin)
    torch.manual_seed(job["take"])
    tts, voice = load_voice(job)
    lines = job["lines"]
    for first in range(0, len(lines), MOST_TOGETHER):
        group = lines[first : first + MOST_TOGETHER]
        for i, (samples, rate) in enumerate(say(tts, voice, group), first):
            soundfile.write(f"{job['out']}/{i}.wav", samples, rate)
            if loud_noise_after_voice(samples, rate) > MOST_NOISE_SECONDS:
                print(f'Noise after "{lines[i]}": use --take.', file=sys.stderr)


if __name__ == "__main__":
    main()
