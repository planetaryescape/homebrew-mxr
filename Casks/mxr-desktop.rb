cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.316"
  sha256 arm: "35e12b68408b736574fe6473807bc29c52f40bcefe52a7b3650e0a8f52d4413e",
         intel: "4a3370c271c95e49e9b0ba33f4a0cf200f6545f94f190a8a5a8d2e885c7ce287"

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
