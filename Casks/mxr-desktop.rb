cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.308"
  sha256 arm: "dbc4af849517c2f8b7f2f6fc5f515ccc4443156c369cfbcfd45544cec01fd550",
         intel: "18b9c40cd6d79ecd16608f42a5ccd427b098141da18c39c3c02fa71fd534b60a"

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
