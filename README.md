# RSP — Read SuperCollider Post Window

A macOS accessibility tool that reads the SuperCollider Post Window aloud via VoiceOver with a single hotkey.

Designed and built by Soheil Zarrinpour with the assistance of AI.

## What It Does

RSP lets blind and visually impaired SuperCollider users hear the latest output from the Post Window instantly, without navigating away from their code. One hotkey press reads the most recent line aloud through VoiceOver.

## How It Works

RSP is a macOS Automator application (`.app`) that wraps an AppleScript. When triggered:

1. It uses **System Events** to access the SuperCollider Post Window text area.
2. It extracts all lines of text and finds the last non-empty line.
3. It sends that line to **VoiceOver**, which speaks it aloud.

## Tools Used

- **macOS Automator** — wraps the AppleScript as a standalone `.app`
- **AppleScript** — accesses SuperCollider's UI via System Events
- **VoiceOver** — Apple's built-in screen reader, used to speak the output

## Setup

1. Download `rsp.app` from the [Releases](https://github.com/sohelz/rsp/releases) page, or build it yourself from `rsp.applescript` using Automator.
2. In **System Settings > Keyboard > Keyboard Shortcuts > Services** (or **Accessibility > Keyboard > Shortcuts**), assign a hotkey to `rsp`.
3. Alternatively, use a tool like [Hammerspoon](https://www.hammerspoon.org/) or [Karabiner-Elements](https://karabiner-elements.pqrs.org/) to bind the app to any key combination.
4. Make sure **VoiceOver** is enabled and **SuperCollider** has Accessibility permissions granted in System Settings > Privacy & Security > Accessibility.

## Usage

While working in SuperCollider, press your assigned hotkey. RSP instantly reads the last Post Window line aloud — no window switching, no mouse, no wasted time.

## Requirements

- macOS 10.9 or later
- SuperCollider
- VoiceOver enabled
- Accessibility permissions for Automator/rsp.app and SuperCollider

## License

MIT
