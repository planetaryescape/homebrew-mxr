cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.379"
  sha256 arm: "693a59ff3a73112b955ba397d0c774dd129699c98475416539891eaf188a0f2d",
         intel: "dbf34e855c4574e666b84e68f4705d3a8f58a788a589d1950f1ceb4028c19c93"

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
