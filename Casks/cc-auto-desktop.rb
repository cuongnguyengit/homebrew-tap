cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.3"
  sha256 arm: "c05594344b1bd3eb9b86946927ad1f6e002a819293040bc2d5255fedd31e0174",
         intel: "f47e2e59cd25aa8f2ad1231a803dff4d2f54a0de807fc0883ba07fc4360e7621"

  url "https://github.com/cuongnguyengit/cc-auto-apt/releases/download/desktop-v#{version}/cc-auto-desktop-#{version}-macos-#{arch}.tar.gz"
  name "CC Auto Desktop"
  desc "Desktop account manager and quota router for Claude Code"
  homepage "https://github.com/cuongnguyengit/cc-auto-apt"

  depends_on macos: ">= :sequoia"

  app "CC Auto.app"

  caveats <<~EOS
    Install Claude Code CLI separately.
    Open CC Auto and configure integrations to use its matching CLI companions.
    Existing full-install profiles are reused. No profile data is deleted on uninstall.
    This build is ad-hoc signed and has not been notarized by Apple.
    After upgrading, quit and reopen CC Auto once, and reload any open
    VS Code window / terminal once, so an already-running helper picks up
    this build's fixes.
  EOS
end
