cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.401"
  sha256 arm: "ffaef0075bea738a3f72216bc8e2ffaa933023494d4c622afe562d61ca355a75",
         intel: "ebf11495a2557af2f5f3cf75a17c78ea3077ecef51831abed0f457cb546aeafa"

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
