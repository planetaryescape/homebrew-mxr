cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.335"
  sha256 arm: "dde48a9f5d9176499943e7c8eb3c98c3eba4c293d5d6578aa27365ae6c43aa78",
         intel: "e34efb79f7caea8c9108dcdc204a2c7efba876e7a0462819d19f90c4362f1d62"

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
