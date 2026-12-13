cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.307"
  sha256 arm: "4777b64ee7036183be007a4ece75c6a8366eeb1b6ca1d1b885f1fb0e000588a4",
         intel: "5e544b5d3a2213c5c0afb5f1d419f36e2a57b299ae86556d96d04b6d2923ce65"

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
