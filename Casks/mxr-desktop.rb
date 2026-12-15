cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.330"
  sha256 arm: "e75c0f3abb33996e777478f3daf4bb5f5723171525169735ad04a1ce93a1dac7",
         intel: "5d736c24b996442bb36a101d7b3265cb919d7e961c073082d41cac670417ca72"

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
