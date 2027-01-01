"""Judges one take of a line: is it clean, are the words right, is it lively?

best_takes.py uses it. A right transcription is not enough: the model can add
a burst of noise, a murmur or a second voice, or lose the last syllable, and
the words are still understood. So the sound itself is measured too.
"""

import difflib
import re

import espeakng_loader
import numpy as np
from phonemizer.backend import EspeakBackend
from phonemizer.backend.espeak.wrapper import EspeakWrapper

EspeakWrapper.set_library(espeakng_loader.get_library_path())
EspeakWrapper.set_data_path(espeakng_loader.get_data_path())
_french = EspeakBackend("fr-fr", language_switch="remove-flags")

RATE = 24000
STEP = 120  # 5 ms
SIZE = 720  # 30 ms
VOWELS = "aeiouyøOAE"

# How far his pitch moves, in semitones. Below this he sounds bored.
LEAST_MELODY = 2.2


def sounds_of(text):
    """The sounds of [text], so "Ça va" and "sa va" are the same."""
    # The s is heard, which espeak doesn't know.
    text = re.sub(r"\bLagos\b", "Lagosse", text)
    text = re.sub(r"\b(\d{1,2}) ?h ?(\d\d)?\b", r"\1 heures \2", text)
    text = re.sub(r"(\d+)[,.]?(\d*) ?€", r"\1 euros \2", text)
    text = re.sub(r"[^\w\s'’-]", " ", text).replace("’", "'")
    if not text.strip():
        return ""
    said = _french.phonemize([text])[0]
    said = re.sub(r"[\s\-ˈˌ‿ː]", "", said)
    # Differences a listener can't be sure of are dropped.
    for a, b in (
        ("ə", ""), ("ɔ̃", "O"), ("ɑ̃", "A"), ("ɛ̃", "E"), ("œ̃", "E"),
        ("ɛ", "e"), ("ɔ", "o"), ("ɑ", "a"), ("œ", "ø"),
    ):  # fmt: skip
        said = said.replace(a, b)
    return said


def readings_of(heard):
    """The ways to say what the listener wrote: it writes numbers in digits."""
    yield sounds_of(heard)
    # "11h30" can be "onze heures trente" and "onze heures et demie".
    for minutes, words in (
        ("15", "et quart"), ("30", "et demie"), ("45", "moins le quart"),
    ):  # fmt: skip
        found = re.search(rf"\b(\d{{1,2}}) ?h ?{minutes}\b", heard)
        if found:
            hour = int(found[1]) + (minutes == "45")
            said = f"{hour} heures {words}"
            yield sounds_of(heard.replace(found[0], said))
    # Letters that are spelled out, such as "VWXYZ".
    if re.fullmatch(r"[A-ZÉ]{2,}[.!?]?", heard):
        yield sounds_of(" ".join(heard))


def alike(a, b):
    """1 when the sounds [a] and [b] are the same."""
    return difflib.SequenceMatcher(None, a, b, autojunk=False).ratio()


def syllables(text):
    return max(1, sum(c in VOWELS for c in sounds_of(text)))


def stretches(mask):
    """Where [mask] is true, as (start, end)."""
    edges = np.flatnonzero(np.diff(np.r_[0, np.asarray(mask, int), 0]))
    return list(zip(edges[::2], edges[1::2]))


class Track:
    """What is heard every 5 ms: a hum (a voice) or a hiss, and how loud."""

    def __init__(self, samples):
        y = samples / (np.abs(samples).max() + 1e-9)
        count = max(1, (len(y) - SIZE) // STEP)
        window = np.hanning(SIZE)
        alone = np.fft.irfft(np.abs(np.fft.rfft(window, 2048)) ** 2)
        tones = np.fft.rfftfreq(2048, 1 / RATE)
        self.hum = np.zeros(count)
        self.deep = np.zeros(count)
        self.pitch = np.zeros(count)
        self.loud = np.full(count, -100.0)
        for i in range(count):
            part = y[i * STEP : i * STEP + SIZE]
            part = part - part.mean()
            self.loud[i] = 10 * np.log10((part**2).mean() + 1e-10)
            if self.loud[i] < -55:
                continue
            power = np.abs(np.fft.rfft(part * window, 2048)) ** 2
            same = np.fft.irfft(power)
            repeats = same[60:330] / alone[60:330] * alone[0] / same[0]
            self.deep[i] = (
                power[(tones > 60) & (tones < 900)].sum()
                / power[tones > 60].sum()
            )
            if repeats.max() <= 0:
                continue  # Nothing repeats in a hiss.
            self.hum[i] = repeats.max()
            # The shortest good match: a longer one is an octave too low.
            first = np.flatnonzero(repeats > 0.92 * repeats.max())[0]
            top = first + repeats[first : first + 12].argmax()
            self.pitch[i] = RATE / (60 + top)
        self.loud -= self.loud.max()

    @property
    def voice(self):
        return ((self.hum > 0.62) & (self.loud > -34) & (self.deep > 0.2)) | (
            (self.deep > 0.75) & (self.loud > -34) & (self.hum > 0.35)
        )

    def melody(self):
        """(how far the pitch moves in semitones, the usual pitch in Hz)."""
        sung = self.pitch[(self.hum > 0.75) & (self.loud > -22)]
        if len(sung) < 8:
            return 0.0, 0.0
        usual = float(np.median(sung))
        tones = 12 * np.log2(sung / usual)
        tones = tones[np.abs(tones) < 14]
        return float(tones.std()), usual


def without_strays(samples, text):
    """[samples] without clicks that stand alone before or after the words."""
    y = np.array(samples)
    ends_open = sounds_of(text)[-1:] in VOWELS
    for _ in range(4):
        track = Track(y)
        parts = []
        for a, b in stretches(track.loud > -52):
            if parts and a - parts[-1][1] < 8:
                parts[-1][1] = b
            else:
                parts.append([a, b])
        if len(parts) < 2:
            break

        def spoken(a, b):
            sure = (track.hum > 0.62) & (track.deep > 0.2) & (track.loud > -36)
            return sure[a:b].sum() >= 8

        (a, b), (after, _) = parts[0], parts[1]
        if not spoken(a, b):
            y = y[max(0, (b + after) // 2 * STEP + SIZE // 2) :].copy()
            continue
        (a, b), (_, before) = parts[-1], parts[-2]
        if not spoken(a, b) and (ends_open or b - a < 6 or a - before > 50):
            y = y[: (a + before) // 2 * STEP + SIZE // 2].copy()
            continue
        break
    fade = min(len(y), 240)
    y[-fade:] *= np.linspace(1, 0, fade)
    return y


def _hisses(samples):
    """How many times there is noise that is equally strong at every pitch."""
    y = samples / np.abs(samples).max()
    size = 360
    count = (len(y) - size) // STEP
    if count < 14:
        return 0
    parts = np.stack([y[i * STEP : i * STEP + size] for i in range(count)])
    power = np.abs(np.fft.rfft(parts * np.hanning(size), axis=1)) ** 2 + 1e-11
    tones = np.fft.rfftfreq(size, 1 / RATE)
    edges = np.geomspace(250, 10500, 13)
    bands = 10 * np.log10(
        np.stack(
            [
                power[:, (tones >= a) & (tones < b)].mean(axis=1)
                for a, b in zip(edges[:-1], edges[1:])
            ],
            axis=1,
        )
    )
    middle = np.arange(12) - 5.5
    slope = np.polyfit(np.arange(12), bands.T, 1)[0]
    level = bands.mean(axis=1)
    rough = (bands - level[:, None] - slope[:, None] * middle).std(axis=1)
    top = np.percentile(bands.max(axis=1), 95)
    flat = (rough < 4.5) & (np.abs(slope) < 1.6) & (level > top - 42)
    steady = np.convolve(flat, np.ones(9) / 9, "same") > 0.6
    return sum(b - a >= 12 for a, b in stretches(steady))


def _starts_with_vowel(samples, track):
    """Whether the first 50 ms sound like an open vowel, not like l, m or n.

    The model likes to say "un lu" for "lu". A vowel is strong around 1000 Hz,
    where these consonants have almost nothing.
    """
    first = np.flatnonzero(track.loud > -30)[0] * STEP + 2 * STEP
    part = samples[first : first + RATE // 20]
    power = np.abs(np.fft.rfft(part * np.hanning(len(part)), 4096)) ** 2
    tones = np.fft.rfftfreq(4096, 1 / RATE)
    open_vowel = power[(tones > 650) & (tones < 1300)].sum()
    hum = power[(tones > 90) & (tones < 450)].sum()
    return 10 * np.log10((open_vowel + 1e-12) / (hum + 1e-12)) > -12


def noises(samples, text):
    """What is wrong with the sound of a take. Empty when it is clean."""
    track = Track(np.concatenate([samples, np.zeros(1200)]))
    loud, hum, deep = track.loud, track.hum, track.deep
    said = sounds_of(text)
    ends_open = said[-1:] in VOWELS
    wrong = []

    parts = [(a, b) for a, b in stretches(track.voice) if b - a >= 4]
    if not parts:
        return ["no voice"]
    solid = [
        (a, b) for a, b in parts if b - a >= 6 and np.median(hum[a:b]) > 0.75
    ] or parts
    a, b = solid[-1]
    sure = np.flatnonzero((hum * (deep > 0.2))[a:b] > 0.7)
    end = a + int(sure[-1]) + 1 if len(sure) else b

    tail = loud[end + 2 :]
    after = [(a + end + 2, b + end + 2) for a, b in stretches(tail > -42)]
    steps = sum(b - a for a, b in after)
    peak = tail.max(initial=-99)
    if ends_open and steps >= 14 and peak > -24:
        wrong.append("noise at the end")
    if not ends_open and (peak > -13 or steps >= 70):
        wrong.append("noise at the end")
    gap = 16 if ends_open else 50
    if any(a > end + gap and b - a >= 3 for a, b in after):
        wrong.append("a sound after the end")

    # The voice should fade out, not stop.
    heard = np.flatnonzero(loud > -60)[-1]
    if loud[max(0, heard - 8) : heard - 1].max(initial=-99) > -20:
        wrong.append("cut short")
    spoken = np.flatnonzero(loud > -28)[-1]
    if ends_open and (hum[max(0, spoken - 9) : spoken + 1] > 0.6).mean() < 0.5:
        wrong.append("last syllable lost")

    # A pause that no comma or full stop asks for is a stutter or a murmur.
    pieces = []
    for a, b in stretches(loud > -40):
        if pieces and a - pieces[-1][1] < 28:
            pieces[-1][1] = b
        else:
            pieces.append([a, b])
    phrases = [p for p in re.split(r"[,.!?…;:—]", text) if p.strip()]
    if len(pieces) > max(1, len(phrases)):
        wrong.append("a pause too many")
    if len(pieces) > 1:
        for (a, b), phrase, where in (
            (pieces[-1], phrases[-1], "end"),
            (pieces[0], phrases[0], "start"),
        ):
            if (b - a) * STEP / RATE < 0.12 * syllables(phrase):
                wrong.append(f"a stray sound at the {where}")

    first = np.flatnonzero(loud > -32)[0]
    if first < 2 and hum[first : first + 4].max() > 0.6:
        wrong.append("start cut off")
    if said[:1] in tuple("lmnv") and _starts_with_vowel(samples, track):
        wrong.append("a sound before the start")
    if said[:1] in ("s", "f", "ʃ"):
        early = (hum > 0.75) & (deep > 0.6) & (loud > -30)
        if early[first : first + 8].sum() >= 5:
            wrong.append("a sound before the start")
    if said[:1] in VOWELS + "nmlvj":
        breath = (deep < 0.25) & (loud > -32) & (hum < 0.62)
        if breath[first : first + 10].sum() >= 5:
            wrong.append("noise at the start")
    if _hisses(samples):
        wrong.append("hiss")
    return wrong
