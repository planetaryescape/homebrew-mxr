cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.302"
  sha256 arm: "b4143b33953b6aff7790343ad6ec071bf2f4087e243524195ca1c53676670bcd",
         intel: "678c29ab128f3824e8c58fdd0098e01225910925ce638d692fc6564a4e7c07be"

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
