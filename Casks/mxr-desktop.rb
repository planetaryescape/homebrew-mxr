cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.377"
  sha256 arm: "37626980416a85db3a4e08e092d691c2c517a344734c06fc907e641781da00f0",
         intel: "71a58228e69055495f004f1a96870a53b0e3f31f67d043c183c36485d07e9550"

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
