cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.371"
  sha256 arm: "83ae17421780b13e150b71d362df474b77ff7088f3f6447df98b4f9de5462115",
         intel: "47a5f09eae80b6cc763e79a8d0c31ccc094702ab744e237fc68812232f23af22"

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
