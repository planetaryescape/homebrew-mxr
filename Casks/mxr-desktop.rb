cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.366"
  sha256 arm: "70c95390d0f0c73751df5de9f16f038ca8c156db3c2970537ef2d14be2753366",
         intel: "848c3cfeabb6296446c26552b8e25fe30465a60ad7f0a0cd1eb04f188c9d5d22"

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
