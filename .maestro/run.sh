#!/usr/bin/env bash
# Plays tour.yaml on a simulator that is already on and has Tutee installed.
# Usage: .maestro/run.sh <name for the files> <device id>
# The film and the pictures end up in build/tour/.
set -uo pipefail

name=$1
device=$2
raw=build/maestro
out=build/tour
mkdir -p "$out/pictures"

maestro --device "$device" test -e DEVICE="$name" \
  --test-output-dir="$raw" .maestro/tour.yaml
status=$?

# What was on the screen, so a failure can be understood from the log.
if [ "$status" -ne 0 ]; then
  maestro --device "$device" hierarchy | grep -E '"(text|accessibilityText)" : "[^"]+"'
fi

find "$raw" -name '*.mp4' -exec cp {} "$out/" \;
find "$raw" -name '*.png' -exec cp {} "$out/pictures/" \;

# The iPhone's film is very large. A Mac can make it smaller by itself.
film=$out/tutee-$name.mp4
if [ -f "$film" ] && command -v avconvert >/dev/null; then
  avconvert --preset Preset1920x1080 --source "$film" --output "$out/small.mp4" \
    && mv "$out/small.mp4" "$film"
  rm -f "$out/small.mp4"
fi
ls -lR "$out"
exit "$status"
