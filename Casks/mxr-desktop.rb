cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.352"
  sha256 arm: "ec2d08484c59fc129846702424ce3adefbc620abea09d69911371af0dae6cd0c",
         intel: "8ec18aa39c321fea53da7e1d4575fe817b4b8e3e4a3f693a7b956d7c23a4b0a6"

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
