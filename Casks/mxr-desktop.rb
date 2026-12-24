cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.387"
  sha256 arm: "01a96beb8beb76fa41e5fd7908216f4d7a777017debe3e9591d7acdb97233221",
         intel: "466262375bb151093d4be270b1f04bf6626a8bcec46470900b89bc7414f5fc28"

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
