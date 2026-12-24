cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.393"
  sha256 arm: "8ebde973418bdea4b35a7ca2f0eb581f92951f0f6082c80bbb17dea5238d0cf6",
         intel: "9d99f89f3747bf3037862b3ab4d5539b0cdd3bc8a67097ad77ac6e97fbcc713f"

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
