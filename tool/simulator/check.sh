#!/usr/bin/env bash
# Opens the first screen once for each way of drawing, and looks for Pompon.
app=com.example.tutee
look() { # name, apk, then the switches to set
  local name=$1 apk=$2; shift 2
  for p in gl_ahb gl_fbo gl_msaa vulkan; do adb shell "setprop debug.rive.$p ''"; done
  for s in "$@"; do adb shell setprop "debug.rive.${s%=*}" "${s#*=}"; done
  adb install -r "$apk" >/dev/null
  adb shell pm clear $app >/dev/null
  adb logcat -c
  adb shell monkey -p $app -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
  sleep 25
  adb shell screencap /data/local/tmp/s.raw
  adb pull /data/local/tmp/s.raw "/tmp/$name.raw" >/dev/null
  python3 "$(dirname "$0")/find_pompon.py" "$name" "/tmp/$name.raw"
  echo "LOG $name"
  adb logcat -d | grep -iE 'rive|pompon|flutter|egl|impeller' | cut -c1-260 | head -40
}
adb shell getprop ro.hardware.egl
adb shell dumpsys SurfaceFlinger | grep -m2 GLES
look warm-up app.apk
look default app.apk
look msaa app.apk gl_msaa=1
look direct app.apk gl_fbo=0
look buffers app.apk gl_ahb=1
look vulkan app.apk vulkan=1
look flutter flutter.apk
