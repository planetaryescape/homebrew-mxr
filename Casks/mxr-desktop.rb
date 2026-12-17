cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.346"
  sha256 arm: "e26f6f212023d0cfb4f157840b617b5cf2fb08195804ca247347a93ebd81d439",
         intel: "d55029e8f1315d9a63655372d8c6b50b1a77425e1cd5169d60ab37a037dbb9ce"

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
