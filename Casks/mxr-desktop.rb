cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.378"
  sha256 arm: "34c3de305cbbe09c046498994b6867a28868c80fe9c1db4e2750aa1885c20b88",
         intel: "3756da949ac2c844e57974cb44ab656c5260e85dfe5713e0bf3d081744d2fd4f"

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
