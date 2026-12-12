cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.304"
  sha256 arm: "f89bd7e24b7bb264f4cb74f6f14c72763c46bd2dd55e075103388ff87f7fbe5a",
         intel: "7848719afec4c0fa38810eeff316d6af6846166ff0e5e40e9a3b55ec7447a870"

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
