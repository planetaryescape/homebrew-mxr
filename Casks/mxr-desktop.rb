cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.333"
  sha256 arm: "7ab35dcb30dc4a994e7ad3a7b7b303f4f18fa1908a6430cabfbf6e5c69eb341d",
         intel: "b4818ee0779a1d2f51a5d9e228315b98c07aa08c203624ecb368db306ad96f31"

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
