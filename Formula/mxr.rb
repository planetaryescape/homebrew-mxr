class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.409/mxr-v0.6.409-macos-aarch64.tar.gz"
      sha256 "be0530c8999b5881ebdffc5541cec0bb05cef10911fef647adbffdeb24fe09e2"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.409/mxr-v0.6.409-macos-x86_64.tar.gz"
      sha256 "20cc28157895efb22edfeab1d52960759b8d69a2e3d7c1646535f8d5b5894460"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.409/mxr-v0.6.409-linux-x86_64.tar.gz"
      sha256 "e824706ece12c43da1e70373355a91a6f175096fe2a53c81922c67332d614f44"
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
