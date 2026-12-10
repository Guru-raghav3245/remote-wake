# Remote Wake

Keep your Mac awake with the lid closed, and open a terminal and file browser on it from your Android phone, from anywhere. Free and private: your phone and Mac talk directly over Tailscale, with no server of ours in the middle.

**Website and downloads: https://remote-wake.vercel.app**

## What you get

**Mac app** (Apple silicon, macOS 13+)
- Stay awake with the lid closed, on AC or on battery. One switch.
- Bundles Tailscale and sets up SSH for you, so there is nothing to configure by hand.
- Phone sessions: terminal programs keep running if your phone drops off, and tools like Claude Code stay logged in.
- A "black box" log, so the phone can tell you why the Mac went offline (battery ran out, no internet, shut down).

**Android app** (arm64)
- Terminal with an extra-keys row and automatic reconnect.
- Files screen: browse the Mac, view text, images, video, PDF and Office files, save or share them.
- `open FILE` typed in a phone session opens the file on the phone instead of the Mac.
- Clear status when the Mac is offline: since when, and the likely cause.

## How it works

1. Install the Mac app, sign in to Tailscale, and switch on stay awake.
2. Install the Android app and sign in with the same Tailscale account.
3. Tap your Mac. Close the lid and leave.

Traffic goes straight from the phone to the Mac over Tailscale (WireGuard). Tailscale's servers only help the two devices find each other.

## Limits

- It keeps a running Mac awake. It cannot wake a Mac that is already asleep or shut down; we tested Apple push and network packets and neither works (see `research/results/`).
- If the battery dies or the power is cut, the Mac stays off until it is plugged in and unlocked (FileVault asks for the password at boot).
- Android only for now. No iPhone app.
- The apps are not signed with a paid certificate, so macOS and Play Protect will warn on first open.

## Build from source

| Step | Command |
| --- | --- |
| Tailscale for the Mac app | `app/build-tailscale.sh` |
| tmux for phone sessions | `app/build-tmux.sh` |
| Go engine for Android | `android-app/build-engine.sh` |
| Android APK | `cd android-app && flutter build apk --release --target-platform android-arm64` |
| Mac app and DMG | `app/build.sh` (build the APK first so it is bundled) |

## Layout

| Folder | What it is |
| --- | --- |
| `app/` | Mac app (SwiftUI) and build scripts |
| `android-app/` | Android app (Flutter + Go engine) |
| `android-proto/` | Go Tailscale engine |
| `agent/` | Root LaunchDaemon and install scripts |
| `site/` | The website |
| `design/` | Design tokens and icon generators |
| `docs/` | Product spec |
| `research/` | Finished experiments |

Releases: https://github.com/Guru-raghav3245/remote-wake/releases

Remote Wake is an independent project and is not affiliated with Tailscale. It bundles Tailscale (BSD-3-Clause) and tmux (ISC).
