cask "mxr-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.309"
  sha256 arm: "547ba0c22705f4dc13da52c6d8164a1a60e29a6c68598413253de8578fa880d9",
         intel: "6f7371b84bc35f6da7ace9b40993dad5a4a2cc4889cf62093eaa8fc3ce185aaa"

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
