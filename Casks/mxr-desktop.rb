cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.380"
  sha256 arm: "2108632ecdfe994d928f1cf51ec3014ea315b4bdae132bcfcce1f3174d7c44b6",
         intel: "b0ce8ec2fa7f11ae597490da1876285ca6b01121cd3aaca8b1b94e65fd5bb191"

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
