cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.350"
  sha256 arm: "22e13ebfd6b93bea7b126805e3b3862fd7aa453eb867b9b04064004a51386826",
         intel: "74079e80b7e751d1bf6e75390d53b7261e8e49f6b94f0d71a30cc41587acf68c"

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
