cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.8"
  sha256 arm: "efcd5c7e9cba7b2945c4ed0f76d98ff10e9a7d660ea48b0c2d67269f71caa1ba",
         intel: "90c732593722f0a57c6a6112733ebedb9de6bc667093e22af0f54b6a801798fb"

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
