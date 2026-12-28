cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.406"
  sha256 arm: "edc22d6131b3b97106947c70947c71ef5cae156e4c8d2772da89ccde03da33d8",
         intel: "d78f87dbe2ad5f5cb28ec82389401b363cc9d1b894c8e49665fb542eed270a6e"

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
