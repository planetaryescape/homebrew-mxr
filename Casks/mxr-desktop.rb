cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.351"
  sha256 arm: "31289d6902578bd058df4fedc54777cb4afd9dfaf4f6fb33556dbd2fe77dc2ea",
         intel: "3440bbaec123df69f6ecfb2f8426a404494d9bb42edc6d8fb323b2d3fbac9e80"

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
