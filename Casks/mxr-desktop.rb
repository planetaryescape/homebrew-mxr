cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.383"
  sha256 arm: "cd0a71547823b13b13eb4b10e9aa016104c7ba0ccc94085987ae7dd529a44a3a",
         intel: "a82a8af9e85cb06da3ef903301e316390f9eccb3b4073d272a0e073bf6c10e7c"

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
