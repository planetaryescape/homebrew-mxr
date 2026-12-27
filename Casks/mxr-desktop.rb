cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.404"
  sha256 arm: "740a95d531c247dc7a1314fb2bd7d80b19c8f72ab9a9f2f1d5ef762eedf2d7ce",
         intel: "df6f8a2791a88cf6bf9fae2ca52815a2208a04fe24aa99c9e606d626d227598d"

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
