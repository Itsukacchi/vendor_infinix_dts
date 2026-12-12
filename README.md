# Prebuilt Infinix DTS Audio (`vendor_infinix_dts`)

Prebuilt **DTS:X Ultra / DTS Audio** (`DtsAudio.apk`, multilib `libdtsaudio.so` soundfx, licenses, tuning configs, and init script) extracted from **Infinix Note 30 (`X6833B`)** stock XOS firmware for MediaTek devices.

## Repository Contents
* `Android.bp` — Soong build rules (`DtsAudio` app & multilib `libdtsaudio`, `libdts-eagle-shared`, `libdtsdsec`)
* `dts-vendor.mk` — Product packages & `/vendor/etc/dts` + `dts.rc` copy rules
* `sepolicy/vendor/` — Required SELinux contexts and rules (`vendor_dts_audio_prop` & `/data/vendor/audio/dts`)
* `proprietary/` — Prebuilt `DtsAudio.apk`, 32/64-bit `soundfx/libdtsaudio.so`, `dts.rc`, and `/vendor/etc/dts/` configs

## Integration Guide
1. **Local Manifest (`.repo/local_manifests/infinix_dts.xml`):** Add remote `Itsukacchi` (`https://github.com/Itsukacchi`) and project `vendor_infinix_dts` (`path="vendor/infinix/dts"`, `revision="main"`).
2. **Inherit in `device.mk`:** `$(call inherit-product-if-exists, vendor/infinix/dts/dts-vendor.mk)`
3. **Audio Effects (`audio_effects.xml`):** Register library `dtsaudio` (`path: /vendor/lib64/soundfx/libdtsaudio.so`) and effect UUID `146edfc0-7ed2-11e4-80eb-0002a5d5c51b` under `<postprocess>` streams (`music`, `ring`, `alarm`).

## Maintainer
* **Itsuka (`Itsukacchi`)** — Source: Infinix Note 30 (`X6833B`)
