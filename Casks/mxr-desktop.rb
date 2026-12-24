cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.381"
  sha256 arm: "fae25eb7c0aeea955ac6608c987757dfc92876b6d26cb9668a49b2660adf57bf",
         intel: "692f42099ada5f4ea14a88ac26f7acddd8e6d220200d1b31b06e869dcc31ee55"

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
