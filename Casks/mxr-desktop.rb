cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.298"
  sha256 arm: "c522a1fe5a890184d65ef2b4fe31aabc69b631de4a29a7c3178cab9f2b83a50e",
         intel: "c19f8a68f9822637698a9096757c188d2ee665550b87b6224910efd190695841"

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
