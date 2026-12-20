cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.358"
  sha256 arm: "166a53a4921040c749a42b7aa0bc8d2beb2f58c86bd52363d92ab32c8fb4ca5d",
         intel: "f37ea8298b2a4bccec5a7954ebc40f0ae4dc236eeb97044ae77ea45eee1ce524"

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
