cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.349"
  sha256 arm: "5a110899fca1889964312e9ffce48833959e9784d5cea6fea8cb7fb68bba1013",
         intel: "dd323f54470d842ad01f1a5e0330d90ed2aa8376d13811ecddcf1c47bad20336"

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
