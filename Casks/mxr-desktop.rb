cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.390"
  sha256 arm: "552dd16b7c8b114397bf82230d4ef672d250842291f626d3bbc107cbd4bb2aaa",
         intel: "c0f53967d29edaf6057ce3e2436aab71f4eed90a45d0242f16bc784b69d7a4f9"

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
