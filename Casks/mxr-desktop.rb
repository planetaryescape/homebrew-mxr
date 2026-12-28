cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.407"
  sha256 arm: "c5ecf33691c22de08bcf0024eb9eefd4ecf8bb0077544e9052c9227bae2bef70",
         intel: "88f8aa3002378c4562e72fed93195372dd558289e857cc214ac34811ec076bd6"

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
