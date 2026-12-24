cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.391"
  sha256 arm: "0aa52bb941c6686c550781421572c595085264b7121b399fd00108be5df1d4f1",
         intel: "6094f6dc5712c068cd548efefb6f6844d6799c5c6322ac48cd4695287f6380b3"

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
