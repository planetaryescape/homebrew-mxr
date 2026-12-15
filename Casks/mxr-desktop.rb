cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.318"
  sha256 arm: "0979f88b5e71a091b7e716afd4910d914ecaeb938b74f9e3b9059b3902b09aff",
         intel: "ee1945a400b8372fba237db3f9caa0f3fd65e696b29a885e46e76cbfe78b4fe9"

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
