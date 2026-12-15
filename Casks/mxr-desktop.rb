cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.332"
  sha256 arm: "dc1da8721dcbfacd945809005b0b672f27eb408d5d4bce9caae9c7973ee1196a",
         intel: "dfbf93ac4da4b895a478e5a4b6cb9d5f2a1f90346050f2915b4b863acb7ba8bc"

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
