cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.311"
  sha256 arm: "11cc3d57944b14e6815da5f9bd903b71f28c032b9620fa47c227b36672e33d78",
         intel: "71622fcbfbde4b170ea72264137084a008cf226efd957d3160c5e91ff1c0e049"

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
