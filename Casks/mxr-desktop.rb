cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.362"
  sha256 arm: "1edd647e2f3c0f06c41d92e4f2d5f651a53c61849b3ed672ced0d965d353fea9",
         intel: "a6cf1af1614e9c0c0189c0aad027c4b95ef8a7c3f23051d6a5a296d309220c95"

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
