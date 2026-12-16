cask "cc-auto-desktop@preview" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0-preview.25"
  sha256 arm: "3aaa6d0da1df59e01dafa36bff8b2bf201aea4cfd5f6019512fddc7f17a28bc4",
         intel: "083887a87a622bfdee99376e0c095159be9b50d472bb74e055a371dbb1c54911"

  url "https://github.com/cuongnguyengit/cc-auto-apt/releases/download/desktop-v#{version}/cc-auto-desktop-#{version}-macos-#{arch}.tar.gz"
  name "CC Auto Desktop Preview"
  desc "Desktop account manager and quota router for Claude Code (preview)"
  homepage "https://github.com/cuongnguyengit/cc-auto-apt"

  depends_on macos: ">= :sequoia"

  app "CC Auto.app"

  caveats <<~EOS
    This is the desktop preview channel. Claude Code CLI is installed separately.
    Open CC Auto and configure integrations to use its matching CLI companions.
    Existing full-install profiles are reused. No profile data is deleted on uninstall.
    This build is ad-hoc signed and has not been notarized by Apple.
    After upgrading, quit and reopen CC Auto once, and reload any open
    VS Code window / terminal once, so an already-running helper picks up
    this build's fixes.
  EOS
end
