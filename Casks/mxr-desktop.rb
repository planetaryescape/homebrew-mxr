cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.364"
  sha256 arm: "0d05cd2fca9ae39945b1b9c6f18b2e33c5b23366a9b178fc5cc1d9d63174b9c7",
         intel: "e84e162c4a78c8c5f0344d65c426ddbc54de07dd36b32a8cf3faf8da6c7aac35"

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
