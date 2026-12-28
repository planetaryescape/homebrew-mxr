class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.405/mxr-v0.6.405-macos-aarch64.tar.gz"
      sha256 "04214e420fbada81428af5ed3c5c711d0f0ed6104bf26b549bb447d3bab2e76b"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.405/mxr-v0.6.405-macos-x86_64.tar.gz"
      sha256 "3928ab3ebd8dff6a1219f8cefcab7d5c6ac3ef5ce5466f2b67be058ec5968e0e"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.405/mxr-v0.6.405-linux-x86_64.tar.gz"
      sha256 "6bf452f875dce4860c06a7ec16dec61b0e981fe8dcab15f5f0953dc2b09383e2"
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
