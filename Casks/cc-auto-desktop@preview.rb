cask "cc-auto-desktop@preview" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0-preview.22"
  sha256 arm: "b9e63471f3b4eafe5edcd6f1729579bdc9717c0d943cd6d72bf90983112176d2",
         intel: "1951a3fcbf45e1cbd07d2c16acd1f95e15536300125fb9e8eb9328a630d0f27b"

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
