class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.382/mxr-v0.6.382-macos-aarch64.tar.gz"
      sha256 "afc6b23adfcd0a46711cdd2d9e9efd5bc35317efee5ed4186f89c85087d4a713"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.382/mxr-v0.6.382-macos-x86_64.tar.gz"
      sha256 "b571a8904afd3f2ee3720a897718f0d55bd357f7a843db8479097b17b35980a0"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.382/mxr-v0.6.382-linux-x86_64.tar.gz"
      sha256 "ff9613cde9b5bafac7d5e6e4213ba92cdaca05ea92036d06e2da03a2de8023b3"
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
