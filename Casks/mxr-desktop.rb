cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.314"
  sha256 arm: "7e3a8b167316f41254d5df55b5c312e179fe98851ce4a8616a39b408d3187e44",
         intel: "7075be25b70e8c78686aac5b7904d707dba1bb16276c313c3f8cfe4b9dbec667"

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
