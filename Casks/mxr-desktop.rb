cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.336"
  sha256 arm: "7069c9e4d107532961f2aea2c45752cd2c8c6d212a62c5876cfca9795d75d2ce",
         intel: "1a596fb586ca5a2d1647c159808395001bc3849d044211eba4b8f80cc0b86296"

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
