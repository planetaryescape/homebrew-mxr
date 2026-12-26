cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.397"
  sha256 arm: "d662b13eecab77b9ae009d8d56b6fea900624d3c4995daef1abbf673b9df8a0d",
         intel: "db6d2eb00dacf67c7be21df97a8f56cdf55755f5afb2e7f69346d14b3014dba1"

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
