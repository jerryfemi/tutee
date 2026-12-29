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


def say(tts, voice, lines):
    """The sound of each line."""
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


def main():
    job = json.load(sys.stdin)
    torch.manual_seed(job["take"])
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
    lines = job["lines"]
    for first in range(0, len(lines), MOST_TOGETHER):
        group = lines[first : first + MOST_TOGETHER]
        for i, (samples, rate) in enumerate(say(tts, voice, group), first):
            soundfile.write(f"{job['out']}/{i}.wav", samples, rate)


main()
