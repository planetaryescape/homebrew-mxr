cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.315"
  sha256 arm: "f462fd2642047153c43f4dba766fdc08a033d017e844f203364fa433f0f666cd",
         intel: "2ce1c81f14fb9ae104df0c1d07df25ebb33d7bd7aba9857fd29e865ad11fa616"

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
