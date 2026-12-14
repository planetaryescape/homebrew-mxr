cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.310"
  sha256 arm: "05e2adcc6eae9e711b453bf75c6aca49da51170f0ac71c069345a1be68562242",
         intel: "9252f7ba1f3c041964a8f59e6e2e177678c0b34d50965ded6788a897ee00470d"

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
