cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.340"
  sha256 arm: "612f564fdd32e7ec934b9e5f7313416189afb8b9b6f1dd6cd1b966810abed726",
         intel: "aa89a4d3814937dce9b76d892e71f18b0f259288a7bac966e58efd0d06a3b06d"

  url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-desktop-#{version}-#{arch}.dmg"
  name "mxr"
  desc "Desktop window for the local-first mxr email client"
  homepage "https://github.com/planetaryescape/mxr"

  depends_on macos: :ventura

  app "mxr.app"

  zap trash: [
    "~/Library/Application Support/dev.planetaryescape.mxr",
    "~/Library/Caches/dev.planetaryescape.mxr",
    "~/Library/Saved Application State/dev.planetaryescape.mxr.savedState",
    "~/Library/WebKit/dev.planetaryescape.mxr",
  ]
end
