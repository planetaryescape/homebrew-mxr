class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.385/mxr-v0.6.385-macos-aarch64.tar.gz"
      sha256 "9aba497cf2b8be61cf1fb701e691d75da509aba431f25b057e9d2fcc82406f2a"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.385/mxr-v0.6.385-macos-x86_64.tar.gz"
      sha256 "1c0814420086387512ca86da261246db7080312ab4dfb56c39e698e712333f4c"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.385/mxr-v0.6.385-linux-x86_64.tar.gz"
      sha256 "f15d7705434c3bb75bebfa041c3aedd1a7327f0364a5950c4e11288cdb3eba61"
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
