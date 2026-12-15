cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.326"
  sha256 arm: "cf63ac9d0f770e9337117cf0fccdde9d13e0d6e40513f835d4981c56d1062901",
         intel: "11836e58dfa133140667045974a449300f20f15c29c57580740a34e6b048bc2e"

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
