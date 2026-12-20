#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${ANDROID_BUILD_TOOLS:?}" "${ANDROID_PLATFORM_JAR:?}" "${SMALI_CLASSPATH:?}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/classes" "$work/helper"
java -m jdk.compiler/com.sun.tools.javac.Main -source 8 -target 8 -Xlint:-options -classpath "$ANDROID_PLATFORM_JAR" -d "$work/classes" \
  validation/reply-stubs/*.java java/com/chatgpt/dailybrief/ReplyCenter.java
"$ANDROID_BUILD_TOOLS/d8" --min-api 26 --lib "$ANDROID_PLATFORM_JAR" --classpath "$work/classes" --output "$work/helper" \
  "$work"/classes/com/chatgpt/dailybrief/ReplyCenter*.class
java -cp "$SMALI_CLASSPATH" org.jf.baksmali.Main disassemble --api 26 "$work/helper/classes.dex" -o "$work/out"
cp "$work"/out/com/chatgpt/dailybrief/ReplyCenter*.smali smali/com/chatgpt/dailybrief/
