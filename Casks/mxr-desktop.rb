cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.303"
  sha256 arm: "027222706a93d4411200fe7a6d0ea07134c65f9b012eb88849b0e7235391004f",
         intel: "7308aecfcbb4d8da84b81108ff8028ff0a9f2e76ac174d7061589d09993d81c0"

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
