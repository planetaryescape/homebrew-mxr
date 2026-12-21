cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.363"
  sha256 arm: "8c6b62973c5717d70b718bec6e93bbb670b84d8f01c5c0628981f42bf8dd26d4",
         intel: "6dcfb30b0c17417671dad7dc547967ae6d706a178cdfa7f8a93f0a8714458ee4"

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
