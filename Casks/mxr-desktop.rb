cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.354"
  sha256 arm: "835c96d969caa9c00d2ad9f1262f31c0fd0c2b7a5f0daf2b7217d1a899208944",
         intel: "4cc5ddbf61195964eab69b7a4236ae904d8c745a2ebf2b25cf8143ef022ff5e4"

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
