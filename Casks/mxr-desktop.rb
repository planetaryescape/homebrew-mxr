cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.301"
  sha256 arm: "13b0f768c0673f89cb7fcbc769451af439d06491325bd51dce478c376609b195",
         intel: "0c27866983c26f0ae0d491cc525b264be8e9baeadfc3667ff9079332d502be0b"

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
