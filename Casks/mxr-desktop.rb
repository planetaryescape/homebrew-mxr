cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.356"
  sha256 arm: "2096d16ac0f741b279ccdd0a8051994927af9e27663aef896f743b4542bb2537",
         intel: "77a44b2b949f7dee58931a3065b4f501a2e6582446c0dfdb2749d6d2a5cd572e"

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
