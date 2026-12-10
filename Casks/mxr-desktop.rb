cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.297"
  sha256 arm: "531ef62d6a85a04b951d380711a891472e53bc107a015debee9dad43617723e2",
         intel: "7db7a154fddc0f51b405416682f0f06332b55c4cf4f0e2b1526eb8b1869d524a"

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
