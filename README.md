# CC Auto Homebrew tap

Native Go CLI for macOS Apple Silicon and Intel. No Python required.

```sh
brew install cuongnguyengit/tap/cc-auto
cc-auto-setup
exec "$SHELL" -l
```

Install [Homebrew](https://brew.sh) first if needed. This is the project's own tap, not homebrew/core or the Mac App Store. If Homebrew asks for formula trust, trust only `cuongnguyengit/tap/cc-auto`.

Install the native [Claude Code CLI](https://code.claude.com/docs/en/setup) separately, then use `cc-account add work` and `cc-account login work`.

```sh
cc-account --help
cc-auto --help
cc-account doctor
cc-auto check --watch -n 0.1
```

Upgrade while preserving local profiles:

```sh
brew update
brew upgrade cuongnguyengit/tap/cc-auto
cc-auto-setup
```

Setup changes only your user integrations and never runs automatically during brew install. Reopen terminals and start new VS Code conversations after setup. Signing into Claude requires your own account. Keychain prompts may need your approval; real-account switching on macOS still needs live validation. See the [CLI guide](https://github.com/cuongnguyengit/cc-auto-apt/blob/main/docs/cli.md).

Binary archives are downloaded from the public distribution repository and verified with SHA-256. This tap does not require access to the private source repository.

## Desktop GUI preview

macOS 15+ on Apple Silicon or Intel:

```sh
brew install --cask cuongnguyengit/tap/cc-auto-desktop@preview
```

The GUI is a separate preview channel. It uses the same full-install
profiles; configure matching CLI companions in Settings. Claude Code CLI is
installed separately. The app is ad-hoc signed, not Apple-notarized; macOS
15+ only. This cask does not disable Gatekeeper or remove quarantine. A
native-routing/OAuth recovery hotfix, **2.0.0-preview.20**, is verified and
described below, and the cask formula in this working tree has already been
updated to `2.0.0-preview.20` with the real archive checksums — but it has
not yet been pushed to this tap, so what `brew install`/`brew upgrade`
actually fetch from the public tap today is still the previously published
cask release.

[Release and checksums](https://github.com/cuongnguyengit/cc-auto-apt/releases/tag/desktop-v2.0.0-preview.6)
for that previously published cask release.

## Desktop preview.20: native routing and OAuth recovery hotfix (verified)

Fixes six native-routing/OAuth bugs — duplicate OAuth refresh, mid-request
account switches, lost 429 recovery state, an incorrect auth-only Busy
status, cancellation-unaware manager locks, and macOS Keychain backoff —
plus four more fixes found during final verification: a production race in
credential projection, a one-use proof that reuses a genuinely later OAuth
renewal instead of spending a second grant, an upgrade barrier so an
already-running older helper can't overwrite the canonical refresh token,
and a fix so a protected session that repairs its own token is actually
woken to continue. This project owns both this Homebrew tap and the public
APT archive; the separate stable CLI-only formula (`cc-auto`, `1.5.3`) is
unaffected — only the desktop preview cask (`cc-auto-desktop@preview`) gets
this fix. All 128 native regression checks pass across all four platforms
(Windows, Linux, macOS Intel, macOS Apple Silicon). See the
[release and checksums](https://github.com/cuongnguyengit/cc-auto-apt/releases/tag/desktop-v2.0.0-preview.20)
for downloads. This build has been submitted to the Microsoft Store
(Submission 19) and is currently **in certification**; it will publish
automatically once certification completes — submission does not mean
approved or live, so check the Store listing for current availability.
GitHub, the public APT archive and this Homebrew tap are each a separate
release channel: check the one you use for whether preview.20 is actually
available there before relying on it.

```sh
brew update
brew upgrade --cask cuongnguyengit/tap/cc-auto-desktop@preview
```

Open CC Auto once after upgrading to confirm integrations. A **one-time**
GUI restart plus a VS Code "Reload Window" / new terminal is also required —
a native process already running from an older build keeps its previous
credentials cached in memory, so this one-time step is needed to pick up the
fix; existing profiles, data and preferences are preserved. macOS 15+ only
(Intel and Apple Silicon); ad-hoc signed, not notarized by Apple — there is
no Gatekeeper bypass.

The cask formula in this working tree has already been updated to
`2.0.0-preview.20` with the real, independently-verified archive checksums.
The separate stable CLI-only formula (`cc-auto`, `1.5.3`) does not include
this hotfix.

## Desktop preview.6: integrated background lifecycle

The tray and CLI share one background backend and the same profiles/settings. Recognized full installations refresh matching companions when the GUI starts. Fresh preferences enable sign-in startup and hidden tray mode; saved opt-outs remain respected. Closing the window keeps background work running where a tray is available. CLI start/stop is reflected in the GUI independently of quota changes. macOS adds a per-user quota-monitoring agent; per-process routing remains separate from global switching.
