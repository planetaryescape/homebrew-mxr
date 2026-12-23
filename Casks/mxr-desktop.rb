cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.374"
  sha256 arm: "5bd7170ce1b9294189e7c9e9ecb4b32720563e1198173aaaa2868304d4c738a7",
         intel: "c53bfd301a14f64326a403aee60be2df58cfd343bcae9e8084f5b9ca16771d64"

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
