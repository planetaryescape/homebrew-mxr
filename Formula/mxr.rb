class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.377/mxr-v0.6.377-macos-aarch64.tar.gz"
      sha256 "ea907ceecf8b6215f2627d7666657a14e41c90abcda8bfffa6bcd36c2d694769"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.377/mxr-v0.6.377-macos-x86_64.tar.gz"
      sha256 "2028dcc2075c3953af6d821240148c05766b6cae40053fda159b842f1410798b"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.377/mxr-v0.6.377-linux-x86_64.tar.gz"
      sha256 "27b18ba3161dd662ed9061feed8a7e51c9a69820a5e80376e2cc04d67b69309d"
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
