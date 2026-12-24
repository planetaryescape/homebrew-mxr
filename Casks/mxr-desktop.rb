cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.382"
  sha256 arm: "99bb8739846888224b17c37e6dcae3c4d4be318bde835d2a7a44b5dee265ac00",
         intel: "03b7bc8e9cddfd157d2cc68e8218e00dc828e3ef2217fc06526ce701097a2555"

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
