# Homebrew Tap, Scoop Bucket & WinGet Manifests for Base

Official package distribution repository for [`smithdak/base`](https://github.com/smithdak/base) — the repository operating-model compiler, runtime guardrail enforcer, org-wide fleet auditor, and compliance packet generator for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity.

## Install

### Homebrew (macOS / Linux)

```bash
brew install smithdak/tap/base
```

Or tap once and install:

```bash
brew tap smithdak/tap
brew install base
```

### Scoop (Windows)

```powershell
scoop bucket add smithdak https://github.com/smithdak/homebrew-tap
scoop install smithdak/base
```

### WinGet (Windows, local manifest)

```powershell
winget install -m winget/
```

## Verify

```bash
base --version
```

- Documentation & Live Showcase: https://smithdak.github.io/base/
- Releases & Checksums: https://github.com/smithdak/base/releases
