# /// script
# requires-python = ">=3.10,<3.14"
# dependencies = [
#   "moshi==0.2.13", "soundfile==0.13.1", "faster-whisper==1.2.1",
#   "phonemizer-fork==3.3.2", "espeakng-loader==0.2.4",
# ]
# ///
"""Says each line several ways and keeps the best take.

record_best.dart starts it. It reads one JSON object from stdin:
  {"voice": ..., "model": ..., "expression": 0.9, "pitch": [150, 235],
   "rounds": 4, "lines": [...], "out": folder}
and saves 0.wav, 1.wav and so on in that folder, with report.json, which says
what is still wrong with each line.

He is never asked for a line alone. "Super !" before it makes him cheerful and
"Voilà !" after it takes the noise the model likes to end with. Both are cut
off at the pauses.
"""

import json
import re
import sys
import time
from pathlib import Path

import numpy as np
import soundfile
import torch
from faster_whisper import WhisperModel

from judge_take import (
    LEAST_MELODY, RATE, Track, alike, noises, readings_of, sounds_of,
    syllables, without_strays,
)  # fmt: skip
from kyutai_voice import load_voice, say_raw, without_noise

# With the listener beside the voice, more wouldn't fit in 16 GB. A graphics
# card has its own memory, and is hardly slower with more at once.
MOST_TOGETHER = 24 if torch.cuda.is_available() else 8

# What he says before the line. None: nothing.
ROUNDS = [
    ["Super !", "Youpi !", "Génial !"],
    ["Super !", "Hourra !", None],
]

# Seconds for each syllable. Slower is dragged out, faster is swallowed.
PACE = (0.13, 0.5)

RESPELLINGS = json.loads(
    Path(__file__).with_name("respellings.json").read_text("utf-8")
)


def spelled_for_voice(line):
    """[line] as the model says it right, with the ending that sounds alive."""
    for written, said in RESPELLINGS.items():
        for a, b in ((written, said), (written.capitalize(), said.capitalize())):
            line = re.sub(rf"(?<!\w){re.escape(a)}(?!\w)", b, line)
    # Dashes and colons make no pause of their own.
    line = line.replace(" — ", " ").replace(" : ", ", ").strip()
    return line if line[-1] in "?!" else re.sub(r"[ .…]*$", " !", line)


def cut_out(samples, has_lead):
    """The line without what was said before and after it, or None."""
    step = RATE // 100
    parts = samples[: len(samples) // step * step].reshape(-1, step)
    loud = np.sqrt((parts**2).mean(axis=1))
    heard = np.flatnonzero(loud > loud.max() * 0.03)
    pauses = np.flatnonzero(np.diff(heard) > 12)
    first = 0
    if has_lead:
        leads = [p for p in pauses if heard[p] - heard[0] > 20]
        if not leads:
            return None
        lead = leads[0]
        first = max(heard[lead] + 4, heard[lead + 1] - 7) * step
        pauses = pauses[pauses > lead]
    ends = [p for p in pauses if heard[-1] - heard[p + 1] >= 15]
    if not ends:
        return None
    last = min(heard[ends[-1]] + 9, heard[ends[-1] + 1] - 3) * step
    if last - first < RATE // 5:
        return None
    line = samples[first:last].astype(float)
    line[:240] *= np.linspace(0, 1, 240)
    line[-480:] *= np.linspace(1, 0, 480)
    return np.concatenate([line, np.zeros(RATE // 10)])


class Listener:
    def __init__(self):
        self.model = WhisperModel("small", device="cpu", compute_type="int8")
        if torch.cuda.is_available():
            on_cpu = self.model
            try:
                self.model = WhisperModel(
                    "small", device="cuda", compute_type="float16"
                )
                self.hears(np.random.default_rng(0).normal(0, 0.1, RATE))
            except (RuntimeError, ValueError) as error:
                print(f"The listener stays off the graphics card: {error}")
                self.model = on_cpu

    def hears(self, samples):
        # It listens at 16 kHz.
        count = len(samples) * 2 // 3
        at = np.arange(count) * 1.5
        low = np.convolve(samples, np.hanning(5) / np.hanning(5).sum(), "same")
        sound = np.interp(at, np.arange(len(low)), low)
        sound = sound / np.abs(sound).max() * 0.7
        quiet = np.zeros(8000)
        parts, _ = self.model.transcribe(
            np.concatenate([quiet, sound, quiet]).astype("float32"),
            language="fr",
            beam_size=3,
            condition_on_previous_text=False,
            without_timestamps=True,
        )
        return " ".join(part.text for part in parts).strip()


def judge(samples, line, listener, pitch):
    """What is wrong with a take, how good it is, and what was heard."""
    wrong = noises(samples, line)
    melody, usual = Track(samples).melody()
    heard = listener.hears(samples)
    words = max(alike(sounds_of(line), said) for said in readings_of(heard))
    if words < 0.985:
        wrong.append("other words")

    beats = syllables(line)
    pace = (len(samples) / RATE - 0.1) / beats
    if not PACE[0] <= pace <= PACE[1] + (0.45 if beats < 3 else 0):
        wrong.append("too slow" if pace > PACE[1] else "too fast")
    # Two syllables have less room to move.
    if melody < {1: 0, 2: LEAST_MELODY - 0.5}.get(beats, LEAST_MELODY):
        wrong.append("flat")
    low, high = pitch
    away = 0.0
    if usual:
        middle = np.sqrt(low * high)
        away = abs(12 * np.log2(usual / middle))
    if not low <= usual <= high:
        wrong.append("too low" if usual < low else "too high")

    # The listener only guesses at a single syllable.
    score = (3 if beats > 1 else 0.7) * words + 0.12 * min(melody, 6) - 0.2 * away - len(wrong)
    return {
        "wrong": wrong,
        "score": round(float(score), 3),
        "heard": heard,
        "melody": round(melody, 1),
        "pitch": round(usual),
        "seconds": round(len(samples) / RATE, 2),
    }


def main():
    job_start = time.time()
    job = json.load(sys.stdin)
    lines, out = job["lines"], Path(job["out"])
    out.mkdir(parents=True, exist_ok=True)
    tts, voice = load_voice(job)
    listener = Listener()
    best = {}
    print(f"Ready to speak after {time.time() - job_start:.0f} seconds", flush=True)
    started = time.time()
    speaking = takes = 0
    for turn in range(job["rounds"]):
        torch.manual_seed(1000 * job["seed"] + turn + 1)
        leads = ROUNDS[turn % len(ROUNDS)]
        waiting = [
            (i, lead)
            for i in range(len(lines))
            if i not in best or best[i]["wrong"]
            for lead in leads
        ]
        if not waiting:
            break
        # Lines of about the same length together, so none waits for another.
        waiting.sort(key=lambda w: len(lines[w[0]]))
        for start in range(0, len(waiting), MOST_TOGETHER):
            group = waiting[start : start + MOST_TOGETHER]
            asked = [
                " ".join(filter(None, [lead, spelled_for_voice(lines[i]), "Voilà !"]))
                for i, lead in group
            ]
            before = time.time()
            said = list(say_raw(tts, voice, asked))
            speaking += time.time() - before
            takes += len(group)
            for (i, lead), (raw, rate) in zip(group, said):
                line = cut_out(raw, lead is not None)
                if line is None:
                    continue
                try:
                    line = without_strays(without_noise(line, rate), lines[i])
                    take = judge(line, lines[i], listener, job["pitch"])
                except (IndexError, ValueError) as error:
                    # One strange take must not cost hours of good ones.
                    print(f"Skipped a take of {lines[i]!r}: {error}", flush=True)
                    continue
                take["asked"] = f"{lead} (round {turn + 1})"
                if i not in best or take["score"] > best[i]["score"]:
                    best[i] = take
                    soundfile.write(out / f"{i}.wav", line, rate)
        left = [i for i in range(len(lines)) if i not in best or best[i]["wrong"]]
        minutes = (time.time() - started) / 60
        print(
            f"Round {turn + 1}: {len(left)} of {len(lines)} lines still have "
            f"something wrong, after {minutes:.0f} minutes",
            flush=True,
        )
    total = time.time() - started
    print(
        f"{takes} takes of {len(lines)} lines in {total:.0f} seconds: "
        f"{speaking:.0f} speaking, {total - speaking:.0f} checking",
        flush=True,
    )
    report = [
        {"french": line, **best.get(i, {"wrong": ["no take"]})}
        for i, line in enumerate(lines)
    ]
    (out / "report.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=1), "utf-8"
    )


main()
