cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.361"
  sha256 arm: "56a6014abb18262d9439875fd2b06d43b9473a0564d6e9e603415ee988d90ca4",
         intel: "9a91883de3925e8d9aad6fc8d85dadec1a7b2129c16de2a49ae5bb48036cbb64"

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
