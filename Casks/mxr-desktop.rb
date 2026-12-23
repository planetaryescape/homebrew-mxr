cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.373"
  sha256 arm: "d8948bf1d2ebe8a3a019a20fc04d69d531d2732da4d9b64724ccd21a4289ca18",
         intel: "80998dba8c41be13d648d7f641f67738cc13c22ae12cef4a32bf40132b211cda"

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
