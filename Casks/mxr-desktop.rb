cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.385"
  sha256 arm: "02f38a1b2c298917d53628a4dea407f84af80700cae5fbb077684de324787c1c",
         intel: "3d571db3ca4546a242c97eea86a72665531a89b420aee642cf35c1230566a126"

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
