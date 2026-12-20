cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.360"
  sha256 arm: "0daadf56baa159804e4bf37e7a1b2df57fa4ca440e8042edf533dd577cd129ed",
         intel: "842539e3523dafca245edadb1c085a4714995e6245c1d6615eff8f0a2bb97d42"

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
