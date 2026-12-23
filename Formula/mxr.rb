class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.375/mxr-v0.6.375-macos-aarch64.tar.gz"
      sha256 "72a3e07feab6ecacd7bf5f6d65b2d2caba664f855bcd32ba6fb9e5df813a1c4d"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.375/mxr-v0.6.375-macos-x86_64.tar.gz"
      sha256 "dd2eb02d1f64e7d56ae46c913bfe3d6fa96a0921ddbe2f3b1a8ee5ba30c1cf32"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.375/mxr-v0.6.375-linux-x86_64.tar.gz"
      sha256 "550ae0892817644112518b19d4f47d8f21a61779349a315ee7eaf9b972d2a828"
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
