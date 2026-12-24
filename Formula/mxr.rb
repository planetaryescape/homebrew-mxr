class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.384/mxr-v0.6.384-macos-aarch64.tar.gz"
      sha256 "6d9d660a9e6451d73baad02ba9d64ab30f6723e9eaf21d9a4f0b6bf940914e63"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.384/mxr-v0.6.384-macos-x86_64.tar.gz"
      sha256 "3cd018a319e6c035cab2f3d979667cb74dd3be83ce679a1e03a347f2ed6a187f"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.384/mxr-v0.6.384-linux-x86_64.tar.gz"
      sha256 "9098926ac98f9df3c9bd3374125135d5eb2720ce105bc482ebe6647df196285e"
    end
  end

  def install
    if File.exist?("bin/mxr")
      bin.install "bin/mxr-runtime", "bin/mxr"
    else
      bin.install "mxr"
    end
    bin.install "mxr-chime-player"
    bin.install "mxr-mailmerge"
    prefix.install "LICENSE-MIT"
    prefix.install "LICENSE-APACHE"
    prefix.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mxr version")
  end
end
