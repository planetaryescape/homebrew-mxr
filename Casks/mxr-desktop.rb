cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.392"
  sha256 arm: "9ed93f047b5c43e9d113c63b2cd47807e7476760e22e04a8a22e500eb2e1b410",
         intel: "969aeec09cf1e92ecdad1f56c7e50719d5657a505aa62a2c1f3efdcf195ee673"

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
