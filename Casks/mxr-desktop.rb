cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.342"
  sha256 arm: "1a74d01f71283a1f3430dcc56a48a6f2365490f047dfe4676af5a8a83727b6b8",
         intel: "ce24997772cec0f8fbdc2807a2dbfea7e2752b96d730041537b382766a8cd43a"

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
