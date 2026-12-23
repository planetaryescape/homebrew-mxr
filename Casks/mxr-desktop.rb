cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.376"
  sha256 arm: "0d42417fbd7de6f145ed46ec4a6ee93dcc76b18e318be99d99c364b00abb6027",
         intel: "c750769f8514145d638b1075c7c08fe3f3113d9c50f144a2f032a450a66139de"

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
