cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.399"
  sha256 arm: "34c6a88fdb6f703feff0f2191b27988e24a910b3e5db9dac00b7941a93365ad3",
         intel: "e3ade94d1fa429db7c1379a4195506c9e533d859f5beca253d4a489f610d7d29"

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
