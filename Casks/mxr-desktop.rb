cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.368"
  sha256 arm: "b332e7991239ea42b8422fa90d7d1630abf26e29f566670f4d2b28e9564cf5f8",
         intel: "c38646f495e14b9376137462777ab18ca0262f0d5bb24247c4615dfc89d1406f"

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
