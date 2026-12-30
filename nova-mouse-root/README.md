# Nova Mouse Root 0.1.0

**Status: experimental integration scaffold — not yet a working Roblox camera fix.**

## Purpose
Nova Mouse targets the Roblox Android OTG mouse problem where camera rotation stops when the pointer reaches the edge of the screen. The intended behavior is Android relative pointer capture (continuous 360-degree camera movement), without changing display density or resolution.

## Required components
- KernelSU Next: installs and manages this root module.
- ZygiskNext + LSPosed (JingMatrix-compatible): required to load the app-process hook.
- A separate LSPosed companion APK containing the Nova Pointer Capture hook.

**Important:** this ZIP only installs the KernelSU-side scaffold and diagnostic. It does not contain the LSPosed companion APK and does not currently change Roblox input behavior. Installing this ZIP alone will not fix the mouse.

## Compatibility
The hook must be validated against the exact Roblox Android build and its native library. Roblox updates can change internal symbols and break compatibility. No compatibility claim is made for Moto G24 until tested on-device.

## Safety
- No DPI, resolution, refresh-rate, or global input settings are changed.
- The diagnostic is read-only and writes to `/data/adb/novamouse/diagnostic.txt`.
- Do not use scripts that disable Android security or conceal root from an app. If Roblox refuses to run on a rooted setup, stop and review the game's supported requirements.

## Install / remove
Install the ZIP in KernelSU Next, then reboot only if KernelSU requests it. To remove, uninstall **Nova Mouse Root** from KernelSU. The uninstall script removes its diagnostic directory.

## Next development step
Build and test the separate LSPosed companion APK, then package it with a verified compatibility check. Until that exists, this project is a scaffold, not a completed fix.
