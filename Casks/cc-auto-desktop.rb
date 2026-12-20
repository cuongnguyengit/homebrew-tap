cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.4"
  sha256 arm: "c3798054f707eae071679008bf3ff7d511c36dc0ea4c0df94e597856eae781fe",
         intel: "d05281f31cf9cbff83983251c47452090166710690141464e02c3d7cef75449a"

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
