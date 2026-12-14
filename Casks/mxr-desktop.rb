cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.317"
  sha256 arm: "1306af487cf8129b0e1effc9b9eeea378c20f199e23e6cc92432d62ce516227b",
         intel: "1a275419a0def233a6281a58a82fbab57088248aafa3ab8e1fa589d8a91a7157"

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
