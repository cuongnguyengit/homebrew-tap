# CC Auto Homebrew tap

## CC Auto Desktop 2.0.7

CC Auto rechecks the current sign-in after your Mac wakes. The session list and timeline show background tasks, and VS Code conversations stay busy until the last pending turn finishes. Existing conversations retain their original account and organization. Wait for running tasks to finish before reloading VS Code.

Run `cc-account session-routing inspect <UUID> --aliases` on the machine running Claude to see all matching local profiles in priority order. Replace `<UUID>` with the Claude session ID. The command excludes transcript text and credentials.

[Download and verify the desktop release](https://github.com/cuongnguyengit/cc-auto-apt/releases/tag/desktop-v2.0.7) or install it on macOS 15+ for Intel or Apple Silicon with Homebrew.

```sh
brew install --cask cuongnguyengit/tap/cc-auto-desktop
```

If Homebrew asks for trust, review [the cask](Casks/cc-auto-desktop.rb) first. To trust just this cask, run `brew trust --cask cuongnguyengit/tap/cc-auto-desktop` and repeat the installation or upgrade.

To upgrade an existing installation, including the previous preview cask, run

```sh
brew update
brew upgrade --cask cuongnguyengit/tap/cc-auto-desktop
```

The tap maps the previous cask name to `cc-auto-desktop`. Quit and reopen CC Auto, then reopen your terminal or reload your VS Code window. Existing profiles are retained. The app is ad-hoc signed and has not been notarized by Apple. The **Notifications** tab lets you turn system banners on or off.

## Standalone CLI 1.5.3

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
