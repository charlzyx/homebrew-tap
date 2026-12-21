# charlzyx/homebrew-tap

Official Homebrew Tap for lightweight, pure-native macOS utilities (**LiteBar** & **TokBar**).

## Quick Install

```bash
# LiteBar · 刘白 — Native macOS 15+ dropdown menu bar organizer & productivity suite (4.3MB, pure Swift)
brew install --cask charlzyx/tap/litebar

# TokBar — Native macOS menu bar token monitor & Cmd+K session search for 15 AI coding agents
brew install --cask charlzyx/tap/tokbar
```

Or tap once:

```bash
brew tap charlzyx/tap
brew install --cask litebar
brew install --cask tokbar
```

## LiteBar · 刘白

> **Give your Mac menu bar space.** Pure Swift & AppKit (zero WebView) for Apple Silicon (`macOS 15 Sequoia` & `macOS 26+ Liquid Glass`).

[![LiteBar Preview](https://litebar.litechao.com/assets/og-cover-en.png)](https://litebar.litechao.com/)

- **Dropdown Menu Bar Organizer** — Keep essential icons visible and tuck the rest into a notch-friendly dropdown panel without losing native app menus.
- **Leader Key Command Mode** — SpaceVim-style single-letter commands (`22+` built-in & system actions) with zero default global shortcut conflicts.
- **Clipboard History & 4-Column Image Gallery** — Direct paste, visual browsing (`⌘2`), desktop pins (`⌘D`), and on-device Apple Vision offline OCR.
- **Retina Screenshots, Desktop Pins & 60fps Hardware Recording** — Window/region/display capture with lossless trim & native GIF export.
- **Option-Tab Window Switcher & Smooth Reverse Mouse Scroll** — Live window thumbnails with `HJKL`, plus independent wheel smoothing/reversal for external mice (leaves trackpad untouched).
- **AI-Ready CLI (`litebar --llm`)** — JSON-first CLI (`--json`) built for Claude Code, Codex, and shell automation.

- Website: [litebar.litechao.com](https://litebar.litechao.com/) ([中文官网](https://litebar.litechao.com/zh/))
- CLI & Agent Docs: [llms.txt](https://litebar.litechao.com/llms.txt)
- Free early-access Pro codes available on the homepage (up to 3 Macs per code).

## Available Casks

| Cask | Description | Homepage |
| --- | --- | --- |
| `litebar` | Native Swift macOS 15+ dropdown menu bar manager, Leader Key command mode, clipboard gallery & offline OCR, screenshot pins, 60fps recorder, window switcher, smooth mouse scroll & AI CLI | [litebar.litechao.com](https://litebar.litechao.com) |
| `tokbar` | Native macOS menu bar token monitor & Cmd+K session search for 15 AI coding clients | [tokbar.pages.dev](https://tokbar.pages.dev) |

## Feedback & Issues

Found a bug or have a feature request for LiteBar or TokBar?
Open an issue at [github.com/charlzyx/homebrew-tap/issues](https://github.com/charlzyx/homebrew-tap/issues).

### OtpBar

```bash
brew install --cask charlzyx/tap/otpbar
```

Homepage: https://otpbar.litechao.com
