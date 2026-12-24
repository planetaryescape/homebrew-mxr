class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.393/mxr-v0.6.393-macos-aarch64.tar.gz"
      sha256 "0978ba91802e9f50936505553a841e81a487375eef9bf6e2fc4f18709037dbf2"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.393/mxr-v0.6.393-macos-x86_64.tar.gz"
      sha256 "3094bacc79dd0bbd0c93425c1cdc9669326e60651685788db29bc022eefe05d6"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.393/mxr-v0.6.393-linux-x86_64.tar.gz"
      sha256 "75b3f11980bca761e0812f4691d06929bb7a0ba52682751f7b67da7c8dd3632d"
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
