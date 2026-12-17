cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.347"
  sha256 arm: "4292fbceb2d8f15f39436c740dd5f5abeba9d6efdcbc5e5f8db3c7419a457afb",
         intel: "e3e2f485ec20cc308326bac964bd4c347d7815ce6cfe5a74b1d74c584d4b8264"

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
