cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.410"
  sha256 arm: "eda886d4e5de12ab2e57b6d00553ad86e3b9d5a00ab6666a28ebce6dbfab397a",
         intel: "d2356274bb5f695cb144bfb2cab992e6cad474320903e7757db332cfe81d9f29"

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
