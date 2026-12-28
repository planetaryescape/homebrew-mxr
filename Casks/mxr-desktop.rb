cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.408"
  sha256 arm: "7fd784a10beae5c0030fe7863216f83b6523d66700667ac78e3b596b436c0dcc",
         intel: "7ef5dc6667164da9203ce1f875b6ac08f74f351aa2db5d96ce74be37d21762b3"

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
