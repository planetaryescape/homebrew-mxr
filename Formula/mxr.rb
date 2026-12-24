class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.386/mxr-v0.6.386-macos-aarch64.tar.gz"
      sha256 "6c2c4f02d38fc2d1acfeebb36afd5507e7e159e098f2b9caea1f5ae8a948d6ee"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.386/mxr-v0.6.386-macos-x86_64.tar.gz"
      sha256 "f2120ad91bb5acb0113d300847178e8ea2048f7c70b1ba207ec1eb9e9a1373f0"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.386/mxr-v0.6.386-linux-x86_64.tar.gz"
      sha256 "a40a4521d032c78da52b5664e823b6944ff983493ee068c3e103249686becd0c"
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
