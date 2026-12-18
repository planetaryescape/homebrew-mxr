cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.348"
  sha256 arm: "ce3ff5799fc0ba34fcc3bb1e21f08cca618070297949eace99aeb97cbb5b3995",
         intel: "b797a2ef0dece9af4ead321258c95aa04b7199983faef2bd607619ead18289ab"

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
