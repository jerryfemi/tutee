"""Records a unit on Kaggle's graphics cards and says how long it took.

    python tool/voice/on_kaggle.py a2-u01

The notebook record_on_kaggle.ipynb runs it, so nobody has to type it. It does
the same as record_best.dart, with a copy of best_takes.py on each graphics
card, but needs no Flutter. The clips end up in one ZIP file, not as MP3 yet:
save_clips.dart does that afterwards.

There is no key or password in here, and none is needed.
"""

import argparse
import json
import re
import subprocess
import sys
import tempfile
import threading
import time
import zipfile
from os import environ
from pathlib import Path

HERE = Path(__file__).parent


def lines_of(unit):
    """[file name, French] of every line of [unit] that names a recording."""
    level, number = re.fullmatch(r"([abc][12])-u(\d\d)", unit).groups()
    content = HERE.parents[1] / f"assets/content/{level}/unit_{number}.json"
    lines = {}

    def visit(node):
        if isinstance(node, dict):
            for path, french in (
                (node.get("audio"), node.get("french") or node.get("answer")),
                (node.get("exampleAudio"), node.get("exampleFrench")),
            ):
                # A line shared with an earlier unit is recorded there.
                if path and french and f"/{level}/u{number}/" in path:
                    lines.setdefault(path, french)
            for value in node.values():
                visit(value)
        elif isinstance(node, list):
            for value in node:
                visit(value)

    visit(json.loads(content.read_text("utf-8")))
    return list(lines.items())


def setting(name):
    """What pompon_voice.dart says about his voice."""
    text = (HERE / "pompon_voice.dart").read_text("utf-8")
    value = re.search(rf"static const {name} =\s*(.+?);", text, re.S)[1]
    return json.loads(value.replace("'", '"'))


def cards():
    try:
        listed = subprocess.run(
            ["nvidia-smi", "--query-gpu=name", "--format=csv,noheader"],
            capture_output=True, text=True, check=True,
        )  # fmt: skip
    except (OSError, subprocess.CalledProcessError):
        return []
    return listed.stdout.split("\n")[:-1]


def main():
    ask = argparse.ArgumentParser()
    ask.add_argument("unit")
    ask.add_argument("--rounds", type=int, default=3)
    ask.add_argument("--first", type=int, help="only this many lines")
    ask.add_argument("--out", type=Path, default=Path("/kaggle/working"))
    ask.add_argument("--without-card", action="store_true")
    ask = ask.parse_args()

    found = cards()
    if not found and not ask.without_card:
        sys.exit("No graphics card. Settings > Accelerator > GPU T4 x2.")
    print(f"Graphics cards: {', '.join(found) or 'none'}", flush=True)

    lines = lines_of(ask.unit)[: ask.first]
    shares = max(1, len(found))
    print(f"{len(lines)} lines of {ask.unit}, {ask.rounds} tries each", flush=True)
    work = Path(tempfile.mkdtemp())
    script = str(HERE / "best_takes.py")
    # Installs what the voice needs before the clock starts.
    subprocess.run(["uv", "sync", "--script", script], check=True)

    started = time.time()
    running = []
    for share in range(shares):
        job = {
            "model": setting("model"),
            "voice": setting("name"),
            "expression": setting("expression"),
            "pitch": setting("pitch"),
            "rounds": ask.rounds,
            "seed": 0,
            "lines": [french for _, french in lines[share::shares]],
            "out": str(work / str(share)),
        }
        process = subprocess.Popen(
            ["uv", "run", "--script", script],
            stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT, text=True, encoding="utf-8",
            env={**environ, "CUDA_VISIBLE_DEVICES": str(share)} if found else None,
        )  # fmt: skip
        process.stdin.write(json.dumps(job))
        process.stdin.close()

        def show(process=process, name=share + 1):
            for line in process.stdout:
                print(f"[{name}] {line}", end="", flush=True)

        reader = threading.Thread(target=show)
        reader.start()
        running.append((process, reader))
    for process, reader in running:
        process.wait()
        reader.join()
    if any(process.returncode for process, _ in running):
        sys.exit("It stopped with an error. Send Claude the text above.")
    minutes = (time.time() - started) / 60

    report = []
    package = ask.out / f"pompon-{ask.unit}.zip"
    with zipfile.ZipFile(package, "w", zipfile.ZIP_DEFLATED) as pack:
        for share in range(shares):
            folder = work / str(share)
            takes = json.loads((folder / "report.json").read_text("utf-8"))
            for i, (path, _) in enumerate(lines[share::shares]):
                report.append({"path": path, **takes[i]})
                if (folder / f"{i}.wav").exists():
                    pack.write(folder / f"{i}.wav", path[:-3] + "wav")
        summary = {"minutes": round(minutes, 1), "cards": found, "lines": report}
        pack.writestr(
            "report.json", json.dumps(summary, ensure_ascii=False, indent=1)
        )
    marked = [take for take in report if take["wrong"]]
    print(f"\nDONE: {len(lines)} lines in {minutes:.1f} minutes")
    print(f"{len(marked)} lines to look at:")
    for take in marked:
        print(f"- {take['french']}: {', '.join(take['wrong'])}")
    print(f"\nDownload this file and give it to Claude: {package.name}")


main()
