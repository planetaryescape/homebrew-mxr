cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.405"
  sha256 arm: "0dbb500cd1751e87a80750ea20c40dbc7a0b486dfb4097ee89aa107a3f0e23f1",
         intel: "a0a82c6ed8147adfb57401a7f72fe4571109b67fe1e7cda9b55f57721f7657bb"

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
