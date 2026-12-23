cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.367"
  sha256 arm: "662a8524c1ae7140efdb12e7dcedf1c8adf9f8e80eb07b030682f7f8a28fb7c9",
         intel: "b2bdf2db0c28cdbb4ed1ee94199df5c6fc7ddd796b6fa1648989924b4d1eb464"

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
