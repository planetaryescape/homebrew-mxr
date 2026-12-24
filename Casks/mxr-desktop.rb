cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.384"
  sha256 arm: "ea84865ebfcfcbbd0b6d9fe16052f8f590ac1d3b730005c2a7dc255bff114632",
         intel: "ace5a7809c17449c4a7e3e530a490a32537221dba43b9b12a4aa236b947755ca"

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
