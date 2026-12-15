cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.322"
  sha256 arm: "f82374d8794a7a1a6c880dd1b79131e45cdfb226df0c994e89c1e81d8626fa34",
         intel: "73be59ddecd8279c0e9a847d8a344cef7ab4dde5c03455edf7c2bb2946bcee7c"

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
