cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.375"
  sha256 arm: "a1ff9602cf2ab6208a2c8ecb7fcc0d404a2d1d38caf9a6c4c33eefe41d428ac1",
         intel: "84bed33fa371bd53142cd810256e5d2b64ef554199d3ab3f7b7444b4bf22ab19"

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
