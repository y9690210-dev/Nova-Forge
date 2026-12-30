# Nova Mouse Root 0.1.0

Initial KernelSU module prototype for investigating the USB mouse edge/input issue.

## What this version does
- Runs a one-shot diagnostic as root after Android finishes booting.
- Saves Android build details, Linux input-device capabilities, Android InputManager state, and visible uinput nodes to:
  `/data/adb/novamouse/diagnostic.txt`
- Does not change display size, DPI, pointer speed, input configuration, or game settings.
- Does not inject, duplicate, block, or rewrite mouse events.

## Why this is diagnostic-only
A reliable global relative-pointer correction needs a validated input-event pipeline. Blindly replaying events through uinput can cause duplicated clicks, feedback loops, stuck buttons, or input loss. This release first gathers the device information needed to design that pipeline safely.

## Install
Flash the ZIP from KernelSU Next > Modules, then reboot. The module does not need an app UI in this diagnostic release.

## Retrieve the report
The report is stored at `/data/adb/novamouse/diagnostic.txt`. Read it with a root-capable file manager or retrieve it with an appropriate root shell.

## Remove
Disable or uninstall the module in KernelSU Next. The uninstall hook removes its diagnostic directory. No persistent Android input setting is changed.

## Device target
Designed as an initial diagnostic for Android 14 / arm64, including the Motorola Moto G24. Compatibility is not yet confirmed.
