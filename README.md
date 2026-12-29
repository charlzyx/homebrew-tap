# charlzyx/homebrew-tap

Official Homebrew Tap for lightweight, pure-native macOS utilities (**PopLeap**, **TokBar**, & **OtpBar**).

> **Brand Upgrade:** LiteBar has been upgraded and renamed to **[PopLeap](https://popleap.app/)** (Apple notarized, v1.0.0). Both `popleap/tap/popleap` and `charlzyx/tap/popleap` install PopLeap; existing LiteBar settings and licenses migrate automatically.

## Quick Install

```bash
# PopLeap — A dozen Mac apps, built as one (native Swift & AppKit, macOS 14+ Apple Silicon)
brew install --cask popleap/tap/popleap
# or via this tap:
brew install --cask charlzyx/tap/popleap

# TokBar — Native macOS menu bar token monitor & Cmd+K session search for AI coding agents
brew install --cask charlzyx/tap/tokbar

# OtpBar — Pure-local macOS menu bar & CLI 2FA / Email OTP utility
brew install --cask charlzyx/tap/otpbar
```

Or tap once:

```bash
brew tap charlzyx/tap
brew install --cask popleap
brew install --cask tokbar
brew install --cask otpbar
```

## PopLeap (formerly LiteBar)

> **A dozen Mac apps, built as one.** Pure Swift & AppKit (zero WebView, Apple notarized) for Apple Silicon (`macOS 14+`). Turn on only what you use; unused modules consume zero background overhead.

[![PopLeap Preview](https://popleap.app/popleap/assets/web/og-home-en.png)](https://popleap.app/)

- **Menu Bar Organizer & App Launcher** — Tuck extra icons into a clean dropdown panel and jump straight to any app with a couple of letters.
- **Leader Key Command Mode** — Single-letter SpaceVim-style commands without global shortcut conflicts.
- **Smart Capture, Callouts, Pins & 60fps Recording** — Snap cleanly to UI elements with Space, annotate with callouts, pin to desktop, or record at 60fps and trim to MP4/GIF.
- **File Shelf & Clipboard History** — Drag-and-shake to summon a floating file shelf for batch moves or instant ZIPs; searchable clipboard history with automatic password skipping.
- **Option-Tab Window Switcher & Smooth Mouse Scrolling** — Live window thumbnails plus independent external mouse wheel smoothing and direction reversal (leaves trackpad untouched).
- **Local-First Quick Notes & AI-Ready CLI (`popleap --llm`)** — Markdown notes synced to a local folder, plus a JSON-first CLI (`--json`) for Claude Code, Codex, and shell automation.

- Website: [popleap.app](https://popleap.app/) ([中文官网](https://popleap.app/zh/))
- Official Tap: [popleap/homebrew-tap](https://github.com/popleap/homebrew-tap)
- Free Local Browser Tools: [popleap.app/tools](https://popleap.app/tools/) (Screenshot Redactor, MOV to GIF, Mouse Polling Rate & Scroll Bounce Test)
- CLI & Agent Docs: [llms.txt](https://popleap.app/llms.txt)
- Pricing: 14-day full free trial (no card required), one-time lifetime license (up to 5 Macs, no subscriptions).

## Available Casks

| Cask | Description | Homepage |
| --- | --- | --- |
| `popleap` | Native Swift macOS toolkit: menu bar organizer, smart capture & 60fps recording, clipboard history, drag-to-shake file shelf, quick notes, Leader Key commands, window switcher, smooth mouse scroll & CLI | [popleap.app](https://popleap.app/) |
| `tokbar` | Native macOS menu bar token monitor & Cmd+K session search for AI coding clients | [tokbar.pages.dev](https://tokbar.pages.dev) |
| `otpbar` | Pure-local macOS menu bar & CLI for 2FA TOTP and Email OTP | [otpbar.litechao.com](https://otpbar.litechao.com) |
| `litebar` | *(Legacy)* Renamed to `popleap` — install `popleap` instead | [popleap.app](https://popleap.app/) |

## Feedback & Issues

- PopLeap bugs & feature requests: [github.com/popleap/popleap/issues](https://github.com/popleap/popleap/issues)
- Other casks in this tap: [github.com/charlzyx/homebrew-tap/issues](https://github.com/charlzyx/homebrew-tap/issues)
