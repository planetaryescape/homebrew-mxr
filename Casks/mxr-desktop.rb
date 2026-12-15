cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.328"
  sha256 arm: "de2f8d3894894eec5f3b5dfc6d4af68795c123e19c6b61b1ec3228218e64b5db",
         intel: "555ed5665a403097bbe0fa4961427a16bcbbf7ba7baa39a1fc5f053c0eb633f8"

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
