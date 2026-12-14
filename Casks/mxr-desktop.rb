cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.313"
  sha256 arm: "1f3c6c7c1d605d05c193075d6588df19bd766ce81423714f2c10af6406b45ef6",
         intel: "7fe8fc5e02324bbda1c4a50e666813a6df4fed3dc06ecf7ce4b14820ab6f38d8"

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
