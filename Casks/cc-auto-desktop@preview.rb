cask "cc-auto-desktop@preview" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0-preview.6"
  sha256 arm: "8dd57a4e30e743d832e85096d2229be362a3f3e5ff5668a0e1402f9a8abb2fec",
         intel: "ff0d6075e6bd900a86f5ebe442b18d9b81421b2a10cbcf1bdd2d656e4e38701e"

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
  EOS
end
