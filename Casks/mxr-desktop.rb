cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.402"
  sha256 arm: "8f26b4015a1816e06488e00fdb1e5b8355dada059a6c4d3129b19251dd1d318a",
         intel: "6b34cd0512910db0c004b2d772182fdc57c7445ae409bd7d33b506f5d1e9f94b"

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
