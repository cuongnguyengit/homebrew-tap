cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.1"
  sha256 arm: "79ef7caab1a764c45026dadd14f8aff0bf950c277ef8b5ef4f969e9e9b42aae2",
         intel: "64d1dbdc1af6b954b2025664d8ea477945e213f9ed45b00243770414dbcfe0eb"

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
