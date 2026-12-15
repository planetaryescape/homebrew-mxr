cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.334"
  sha256 arm: "ad7f34ec4f9b7ab1e41b51523a0da10b32c1134d40573c1a5541f5b1d882da14",
         intel: "3868be76bb5ed0708abdd6c1adf6c9b1d39ec5c4bafb91dec2ec553acac9f520"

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
