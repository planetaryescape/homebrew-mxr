cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.396"
  sha256 arm: "c516ef7839ff31791508563c227108b3acbc713b833b73d2810af9b372ae80cd",
         intel: "d31b66bd52da581d4b1a4cffd9317e6c01a8689a8185e110b52fcd25339211ed"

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
