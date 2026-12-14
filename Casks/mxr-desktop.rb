cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.312"
  sha256 arm: "ab6e0ced4826e81117aeb986bb4ea8fb913f626b339fbba4e74961336d34ebfc",
         intel: "162b64b576075b9009bb7f207f331694480f2a4012c5b805727d2a19e7923544"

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
