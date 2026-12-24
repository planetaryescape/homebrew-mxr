cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.389"
  sha256 arm: "7d49c7295cbcaaf2a1f3ae9549025727a7135d7d2363bd99234f924e3b080577",
         intel: "36be6848ec3b563a1256c27f50f7aa4381bab7f919735a443a541dfa6d0be91a"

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
