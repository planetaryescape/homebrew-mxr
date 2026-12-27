cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.403"
  sha256 arm: "4fca5a3fda6c7e6847d9bfc13fb9e9cca774d78bdf2196b8db4c8495d2f3f501",
         intel: "cb2d07ded6cc7d158893da1b7efa550f835add42175cc9c8b2f1c6c4d7d156ab"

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
