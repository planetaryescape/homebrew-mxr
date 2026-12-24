cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.388"
  sha256 arm: "ae8ad0139a8197fa1e7fecb45b3b025aac52d97e838780199d2e0f34f3ca6617",
         intel: "05df120ac207599aa6eed80dbaf61b1d542824d698512e057fdf2640f3feea5b"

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
