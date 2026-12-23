class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.373/mxr-v0.6.373-macos-aarch64.tar.gz"
      sha256 "fcfa35146b70015225a1eb6b680ed110a5a74d4a52f19ac25a9b670ba9139501"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.373/mxr-v0.6.373-macos-x86_64.tar.gz"
      sha256 "ec301c56f0548469c112043f484b2f9376071622644ff905a6cbe922f3ed9c00"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.373/mxr-v0.6.373-linux-x86_64.tar.gz"
      sha256 "39bff4c9efe81c29c1d2ceeafa93a30c3d6fb81e60fd61fa6bf5b1c25185d1a5"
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
