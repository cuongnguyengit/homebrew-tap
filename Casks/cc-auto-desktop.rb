cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.11"
  sha256 arm: "ae0bcb2e6b24b8203e6bca5aa100b9dd35a322049f8b30aebbe2c00db382b02c",
         intel: "268f9ef543428df165413b520235a40c393809c0ef868fdd79d97c8b92e8b185"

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
