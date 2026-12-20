#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${ANDROID_BUILD_TOOLS:?Path to SDK Build Tools 35}"
: "${ANDROID_PLATFORM_JAR:?Path to platforms/android-35/android.jar}"
: "${SMALI_CLASSPATH:?Classpath for smali 2.5.2 and dependencies}"
: "${UNSIGNED_ALIGNED_APK:?Absolute path for the unsigned output APK}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/classes" "$work/helper"
java -cp "$SMALI_CLASSPATH" org.jf.smali.Main assemble --api 26 smali -o "$work/classes.dex"
java -m jdk.compiler/com.sun.tools.javac.Main -source 8 -target 8 -Xlint:-options \
  -classpath "$ANDROID_PLATFORM_JAR" -d "$work/classes" java/com/chatgpt/dailybrief/CompactCard.java
"$ANDROID_BUILD_TOOLS/d8" --min-api 26 --lib "$ANDROID_PLATFORM_JAR" --output "$work/helper" \
  "$work/classes/com/chatgpt/dailybrief/CompactCard.class"
"$ANDROID_BUILD_TOOLS/aapt2" compile --dir res -o "$work/res.zip"
"$ANDROID_BUILD_TOOLS/aapt2" link -I "$ANDROID_PLATFORM_JAR" --manifest AndroidManifest.xml \
    -A assets --min-sdk-version 26 --target-sdk-version 35 --version-code 19 --version-name 2.8.3 \
    -o "$work/resources.apk" "$work/res.zip"
python3 - "$work" <<'PY'
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import sys
root=Path(sys.argv[1])
with ZipFile(root/'resources.apk','a',compression=ZIP_DEFLATED) as apk:
    apk.write(root/'classes.dex','classes.dex')
    apk.write(root/'helper/classes.dex','classes2.dex')
PY
"$ANDROID_BUILD_TOOLS/zipalign" -f 4 "$work/resources.apk" "$UNSIGNED_ALIGNED_APK"
"$ANDROID_BUILD_TOOLS/zipalign" -c 4 "$UNSIGNED_ALIGNED_APK"
unzip -tq "$UNSIGNED_ALIGNED_APK"
"$ANDROID_BUILD_TOOLS/aapt2" dump badging "$UNSIGNED_ALIGNED_APK" | sed -n '1,16p'
