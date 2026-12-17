cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.345"
  sha256 arm: "217da086611d651f0f7a272c0287d68ccf8fc016ca364934e5b6c0ceea53272b",
         intel: "f67cd9b8fe64ca1c5e5d8b389378633273c1c3e9b61868a77efd6351acdb1f30"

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
