cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.319"
  sha256 arm: "842684d85dfe906dbc023f016988d3e18a4be4354ce3aaab2d60c9183b994a30",
         intel: "dbda83e296a6a4125f9b46cb0a4f8eb082ddaf71cc8d88d2541772f6e07f10fb"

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
