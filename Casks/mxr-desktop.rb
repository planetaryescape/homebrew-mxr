cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.338"
  sha256 arm: "8150855bde94ee36b222dc025cb4ba3c444aca11f676098998c965e1cc7853a9",
         intel: "1602b5157c186d1f75056969928d20c42dc0e19c74b0d5ba0b8c98d3e864de24"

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
