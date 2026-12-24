class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.389/mxr-v0.6.389-macos-aarch64.tar.gz"
      sha256 "f4852cc274e803f7c06b74e1b2591ed725af686d2cae9f90a22a232e0839403c"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.389/mxr-v0.6.389-macos-x86_64.tar.gz"
      sha256 "495beddea40cbbb39f0b26cf64a54f9f0c18e139569d98a4d574d1e0ef688fa6"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.389/mxr-v0.6.389-linux-x86_64.tar.gz"
      sha256 "df3aa40cba6440952dd5d09e481e33aabd608d31f94629cc050c2fb0970b37a1"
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
