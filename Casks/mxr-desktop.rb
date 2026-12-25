cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.394"
  sha256 arm: "d85649d8ad111715f12a5c8969b3958a64e8299239101ab0cae992aa974c56d1",
         intel: "0da73e8fca4b2399b4d8a8c9490ec3bc3f1183e9cbfc3210749a90411864d562"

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
