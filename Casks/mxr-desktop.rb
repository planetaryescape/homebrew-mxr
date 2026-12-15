cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.320"
  sha256 arm: "edd9fe7302c865c05e6165f2d84e8399c830c51697f544e10c8d6dbd3c818742",
         intel: "7a3693919bf9de5589ca20cd7eac4dbba3c212da93185ccdbb53c45ead3b97a2"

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
