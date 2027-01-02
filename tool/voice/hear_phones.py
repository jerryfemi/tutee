# /// script
# requires-python = ">=3.10,<3.14"
# dependencies = [
#   "torch", "transformers==5.27.1", "numpy",
#   "phonemizer-fork==3.3.2", "espeakng-loader==0.2.4",
# ]
# ///
"""Finds when each French sound is said in a recording.

hear_phones.dart starts it. It reads from stdin
  [{"path": ..., "french": ...}, ...]
and writes, for each line, its sounds in order with the millisecond each one is
heard at: [[["b", 40], ["ɔ", 120], ...], ...].

The sounds of a line come from eSpeak, which knows French spelling. A speech
model trained on French (free, MIT licence) finds them in the recording.
"""

import json
import os
import re
import subprocess
import sys

# The plain download, which every network allows.
os.environ.setdefault("HF_HUB_DISABLE_XET", "1")

import espeakng_loader
import numpy as np
import torch
from phonemizer.backend import EspeakBackend
from phonemizer.backend.espeak.wrapper import EspeakWrapper
from transformers import AutoModelForCTC, AutoProcessor

MODEL = "Cnam-LMSSC/wav2vec2-french-phonemizer"
REVISION = "12cd9dbad43d19ccebfe89041a7aad2df7133230"
RATE = 16000
FRAME_MS = 20  # one step of the model


def samples(path):
    raw = subprocess.run(
        ["ffmpeg", "-v", "error", "-i", path, "-ac", "1", "-ar", str(RATE),
         "-f", "f32le", "-"],
        capture_output=True,
        check=True,
    ).stdout
    return np.frombuffer(raw, np.float32)


def align(chances, tokens, blank):
    """The frame at which each of [tokens] starts: the likeliest way through
    [chances] that says all of them in order (CTC forced alignment)."""
    states = [blank]
    for token in tokens:
        states += [token, blank]
    states = np.array(states)
    frames, count = len(chances), len(states)
    # A blank between two sounds can be skipped, unless they are the same one.
    can_skip = np.zeros(count, bool)
    can_skip[3::2] = states[3::2] != states[1:-2:2]
    best = np.full(count, -np.inf)
    best[:2] = chances[0, states[:2]]
    moves = np.zeros((frames, count), np.int8)
    for t in range(1, frames):
        came = np.full((3, count), -np.inf)
        came[0] = best
        came[1, 1:] = best[:-1]
        came[2, 2:] = np.where(can_skip[2:], best[:-2], -np.inf)
        moves[t] = came.argmax(0)
        best = came.max(0) + chances[t, states]
    state = count - 1 if best[-1] >= best[-2] else count - 2
    if best[state] == -np.inf:
        raise ValueError("The recording is too short for its line")
    starts = [0] * len(tokens)
    for t in range(frames - 1, -1, -1):
        if state % 2 == 1:
            starts[state // 2] = t
        state -= moves[t, state]
    return starts


def main():
    lines = json.load(sys.stdin)
    EspeakWrapper.set_library(espeakng_loader.get_library_path())
    EspeakWrapper.set_data_path(espeakng_loader.get_data_path())
    espeak = EspeakBackend(
        "fr-fr", with_stress=False, language_switch="remove-flags"
    )
    model = AutoModelForCTC.from_pretrained(MODEL, revision=REVISION).eval()
    processor = AutoProcessor.from_pretrained(MODEL, revision=REVISION)
    vocab = processor.tokenizer.get_vocab()

    heard = []
    for line in lines:
        # Apart at punctuation, so no sound is carried over a pause.
        parts = [
            part
            for part in re.split(r"[.,;:!?…«»\"()]+|\s[-–—]\s", line["french"])
            if re.search(r"\w", part)
        ]
        said = "".join(espeak.phonemize(parts, strip=True))
        phones = [c for c in said if c in vocab and c != "|"]
        if not phones:
            raise ValueError(f"No sounds in {line['french']!r}")
        sound = processor(
            samples(line["path"]), sampling_rate=RATE, return_tensors="pt"
        )
        with torch.no_grad():
            logits = model(sound.input_values).logits[0]
        chances = torch.log_softmax(logits, -1).numpy()
        try:
            starts = align(chances, [vocab[c] for c in phones], vocab["[PAD]"])
        except ValueError as error:
            raise ValueError(f"{line['path']}: {error}") from error
        heard.append([[c, t * FRAME_MS] for c, t in zip(phones, starts)])
        if len(heard) % 500 == 0:
            print(f"Heard {len(heard)} of {len(lines)}", file=sys.stderr, flush=True)
    json.dump(heard, sys.stdout, ensure_ascii=False)


main()
