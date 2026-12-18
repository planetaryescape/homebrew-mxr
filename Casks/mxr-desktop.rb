cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.353"
  sha256 arm: "85c19dbbf7647810560fb48d15382e3f02f239396a9138e0f66740e70dca442d",
         intel: "57120d53762e025e9963a45039ddf100cde12eb2bc1d0d7240c89d7cb87f1a4a"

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
