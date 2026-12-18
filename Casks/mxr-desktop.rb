cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.355"
  sha256 arm: "6702d65a0fd71496d894354762edd8fb8cdae50b1596375a3c6894c3f126c61e",
         intel: "91c19051e07091258fc1eaad122467e038a3dca89497f4b0fedfed6e160dceb5"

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
