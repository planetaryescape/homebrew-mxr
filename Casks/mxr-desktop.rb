cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.337"
  sha256 arm: "706231cb307a7a425cb774b8d4c1131f8242e6079d399093243b273448f93d96",
         intel: "d6a980b151b2a0a121470b3111140c130ddf21a06873cd1908c77ca9a937d90d"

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
