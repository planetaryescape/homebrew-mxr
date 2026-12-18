cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.357"
  sha256 arm: "8b6cec4116acfc5e315f37a619aab4c8b4d66ac66c413321ef3dd032360487a9",
         intel: "06ce07d4fd30b30179b8a1053fefc12412d1b3ac9f2c1732b28161dc915d7d15"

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
