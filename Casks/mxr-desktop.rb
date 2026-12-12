cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.305"
  sha256 arm: "3ba6081413157bad63e282fe6e06a8faff328517f0eb61b222756e220e519e43",
         intel: "811cdff241ced10eee42089f8c35dfd985f9ffa33f68f3501b1e4d5e533fc936"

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
