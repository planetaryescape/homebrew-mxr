cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.321"
  sha256 arm: "e08c71dbe2a2390a1f1e574d721a361a70962eb9924a8b0a1fc3f3279f4150e8",
         intel: "bb5e5de58828e2b76ca5493fe1069f92e9d2218477282ad61dcb22a5abb1ca8b"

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
