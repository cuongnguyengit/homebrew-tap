cask "cc-auto-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0"
  sha256 arm: "d70cea64e65153216661625912f42cbf493aab8271c1b23ac830da5a643505db",
         intel: "726ad68930392707c5a6972f876aca0503c184988b985bd56d49b1f1107a4379"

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
