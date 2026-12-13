# VacuumTube for Android (hardened fork)

Unofficial YouTube TV wrapper for Android TV: a `WebView` showing `youtube.com/tv` with the page-side
modules of [VacuumTube](https://github.com/shy1132/VacuumTube) by shy1132. This is a fork of
[jowvikz/VacuumTube-Android](https://github.com/jowvikz/VacuumTube-Android), which did the Android port.

Not affiliated with YouTube or Google. It blocks ads by default, which YouTube's terms of service do
not allow; use it at your own risk.

## What differs from the original port

* The page-to-app bridge is now registered (settings had no effect before)
* WebView remote debugging off, app backups off
* LAN cast server removed (**no casting from a phone**)
* Microphone permission removed (**no voice search**)
* No clipboard access or arbitrary intents from page script; only https YouTube/Google pages load
* On TV: Back goes to YouTube, and there are no touch buttons, phone keyboard or video cropping
* Permissions: `INTERNET` and `ACCESS_NETWORK_STATE` only

## Tested

NVIDIA Shield TV Pro (Android 11), WebView 158: sign-in, search, playback, home layout, NVIDIA remote,
and an IR remote through a Flirc receiver. **Not tested:** phones, tablets, other TV boxes, whether ad
blocking works, the other optional modules. The page tests (`tools/smoke-test.mjs`) use a simulated page.

## Install

Download the APK from [Releases](https://github.com/sovereignalmida/VacuumTube-Android/releases), check
its SHA-256 against the release notes, then `adb install VacuumTube-Android.apk`.
There is no auto-update.

## Build (Linux)

Needs Node, JDK 17 and a directory `$SDK` holding Android `build-tools/` (35.0.0) and `platform/`
(android-35), plus your own signing key with alias `vacuumtube`.

```sh
node tools/bundle-preload.mjs
SDK=/path/to/sdk KEYSTORE=release.p12 KS_PASS_FILE=pass.txt tools/build-apk.sh
```

The documents in `docs/` come from the original port and describe features this fork removed.

## Licence

MIT, see [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md).
