cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.409"
  sha256 arm: "0ebdb98d0332ed865d8407764ba33353acff2e9cf08aa0d145e9040744a41c06",
         intel: "40bbcb732a5c9854e4d912b8a7ee5128ba42048142fdadb4c4f335a229263432"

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
