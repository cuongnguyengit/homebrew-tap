cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.5"
  sha256 arm: "6ecf33ca5f6953d7421c727c36093eb4d44fda7044d1d15e1ea1e1d6882af4c3",
         intel: "ef24934c624965b97b03e09766961a96443e017bd75a7a576cadbcb9382b0064"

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
