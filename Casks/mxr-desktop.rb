cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.398"
  sha256 arm: "ab6141cb2937c90440959ec295a272e6e47a5a39943fc18217c3370e1432b7e9",
         intel: "7a10790a2f8a903bec6de4ee3eda513a0fb06b5aa6f216369152d19e34b786ed"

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
