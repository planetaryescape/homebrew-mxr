cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.400"
  sha256 arm: "16345e86ab61d120a8ef8477c03398b3a27dc908826418223368527a63a3aa30",
         intel: "1afce88d1e4768bcabebcd1d07b5af6a7ab10f1e2ecc5e2516aa5d4c0e5e8fa4"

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
