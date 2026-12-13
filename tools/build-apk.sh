#!/usr/bin/env bash
# Linux equivalent of build-apk.ps1: aapt2 + javac + d8 + zipalign + apksigner, no Gradle.
# Needs: SDK (dir with build-tools/ and platform/), KEYSTORE, KS_PASS_FILE. Bundle first:
#   node tools/bundle-preload.mjs
set -euo pipefail
cd "$(dirname "$0")/.."
: "${SDK:?}" "${KEYSTORE:?}" "${KS_PASS_FILE:?}"
BT="$SDK/build-tools"; JAR="$SDK/platform/android.jar"; B=build
test -s app/src/main/assets/vt/preload.bundle.js
rm -rf $B/gen $B/classes $B/dex $B/apk dist; mkdir -p $B/gen $B/classes $B/dex $B/apk dist
"$BT/aapt2" compile --dir app/src/main/res -o $B/apk/res.zip
"$BT/aapt2" link -o $B/apk/base.apk -I "$JAR" --manifest app/src/main/AndroidManifest.xml \
  -R $B/apk/res.zip --java $B/gen --auto-add-overlay --rename-manifest-package io.github.sovereignalmida.vacuumtube \
  --min-sdk-version 24 --target-sdk-version 35
javac --release 17 -Xlint:-options -classpath "$JAR" -d $B/classes $(find app/src/main/java $B/gen -name '*.java')
"$BT/d8" --release --lib "$JAR" --min-api 24 --output $B/dex $(find $B/classes -name '*.class')
(cd $B/dex && jar --update --file ../apk/base.apk classes.dex)
(cd app/src/main && jar --update --file ../../../$B/apk/base.apk assets)
"$BT/zipalign" -f -p 4 $B/apk/base.apk $B/apk/aligned.apk
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-pass "file:$KS_PASS_FILE" --ks-key-alias vacuumtube \
  --out dist/VacuumTube-Android.apk $B/apk/aligned.apk
"$BT/apksigner" verify --print-certs dist/VacuumTube-Android.apk
"$BT/aapt2" dump permissions dist/VacuumTube-Android.apk
sha256sum dist/VacuumTube-Android.apk
