cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.359"
  sha256 arm: "73957b59cf33ca28c317bc4f28850340490a018704accd4f85ac08917559d1c1",
         intel: "52fe7ace117c7084100569a659dfb516e3207fedb3f8d5659501fdc0bd862d54"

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
