cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.365"
  sha256 arm: "ee270ba4663c99e3d4bb1082f8e794da31ac057283a3aafe82958c5493108959",
         intel: "c38d8b5f9d5d933e276b6269ea67aa919d85e3a9b362b6fb80e16e7521122285"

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
