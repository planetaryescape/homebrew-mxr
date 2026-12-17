cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.343"
  sha256 arm: "e8751eac4d7b6f66295f18b5367c1342bf889eead052727558703674402be6ae",
         intel: "49c63864d236f293629040127d5509dc6e09b500da0f92ef3fad2f71d26fa03c"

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
