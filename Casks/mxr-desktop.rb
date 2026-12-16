cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.339"
  sha256 arm: "4587a707c2fff729979978200680fcd069f5c8efcde454c1b6d687653157b728",
         intel: "83840c84d3962e241b7b7b7146c60cffde30a2b9bc501ab36ddfbb3426f59612"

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
