cask "cc-auto-desktop@preview" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0-preview.20"
  sha256 arm: "3afe596d9dcc72faee196dd4a0d7ec19dad3c8d7db06f52db629087873737252",
         intel: "313e98b23adbeaac4b146129b3c38a5ac6a2582a6f5adffbf3a4d008089d6fbe"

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
