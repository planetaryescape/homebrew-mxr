cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.341"
  sha256 arm: "0e739f69a8cd2a5febe4ff733c6c652ff0394cd9be1fdcb8602d761f8281343e",
         intel: "9ddf113d9b8c39093e6ab6864ea4d9dd1e048e4c1d6bb00bb30c9233a7a18750"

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
