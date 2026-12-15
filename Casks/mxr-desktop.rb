cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.329"
  sha256 arm: "a9d470042ae9ad988247b50abdd74ac6b3691d11e1a7f9d253cf4ee3966c789d",
         intel: "c7fdeaba8eb171d557215385598cf1e0c059d415f0babc7d10c80bdc33a585d5"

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
