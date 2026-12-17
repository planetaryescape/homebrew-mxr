cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.344"
  sha256 arm: "3e26072d3ca3f15f2582f9dd743868ef9b2d8f6d66f499ab348ea75841ddbbb0",
         intel: "6426b01ca7f2d5396ae8a763d838d792650a1c2cd8c90bc41540f7118676e693"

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
