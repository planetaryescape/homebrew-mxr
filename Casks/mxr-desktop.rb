cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.369"
  sha256 arm: "bee857cc1d8daf81c64cc91ad5b8abb8dd583db082ec572598070caa02c1efc5",
         intel: "e9877e2871565fdf4b4d6122dffffad03198f29041d115f66720cf5a3c95370c"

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
