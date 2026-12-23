cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.372"
  sha256 arm: "9dcf827c6bfb643062b537034897ff27b4975fe3fa6e77f56c649178c45bdb2b",
         intel: "47d3db273d1e0a57519306ad69d679d548504288a8034db5f6c279045ce233c1"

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
