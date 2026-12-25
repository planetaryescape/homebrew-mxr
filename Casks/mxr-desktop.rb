cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.395"
  sha256 arm: "71390f6a82cfb0dd93947701630a1c66f9886a17ec78c72f8d44effd7ecb1426",
         intel: "d22425c8006d4fad20cd534b9a2bd975d090a38051ecac103883dd7568a355e3"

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
