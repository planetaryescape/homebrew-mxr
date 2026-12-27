class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.403/mxr-v0.6.403-macos-aarch64.tar.gz"
      sha256 "89111a4a2203753fa356f6c3d058d98c504c0b9c8708fc291594ea90b230eafa"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.403/mxr-v0.6.403-macos-x86_64.tar.gz"
      sha256 "a8ad9fefaa2891a1cdaead299ff0b5b6a57ced7ad9ed89421eca8e4b61cff783"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.403/mxr-v0.6.403-linux-x86_64.tar.gz"
      sha256 "000e59486b3cb04f9285645c83c11be51bff3982371965a5d31aae6e60da8bdb"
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
