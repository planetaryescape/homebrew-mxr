cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.386"
  sha256 arm: "20873c975672b396b55937677342a1369ac6e2520b0c23c48a19b98b3363ec91",
         intel: "7c2e33dc4dcb74aa55746dca349dd6dbe0b22cfec76604ec0b1c4a1acc794c23"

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
