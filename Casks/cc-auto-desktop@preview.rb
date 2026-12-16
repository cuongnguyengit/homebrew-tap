cask "cc-auto-desktop@preview" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0-preview.21"
  sha256 arm: "4d62abccdd48f346c3fab7945a74349759991d115e790613ec2257fcb89c1d33",
         intel: "df8a2ad01bf7c7e9d2678c9d463f28ad37667692e0dd03d50951a3daa51a71ed"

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
