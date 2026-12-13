cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.306"
  sha256 arm: "d27c0b6d57f7077ed9733e5a696bda845b8366a60974a5573310bb5f95810ded",
         intel: "431d442f5e12de3fb376e0a5d5ff17bedf0f1f60a5435c45324b98aa8572bf92"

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
