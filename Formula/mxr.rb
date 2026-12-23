class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  version "0.6.367"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-macos-aarch64.tar.gz"
      sha256 "bd7c93616747e1be00544e80240912bdeefdcf08c7d150d12de875c1a440e014"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-macos-x86_64.tar.gz"
      sha256 "e87d5731c2c38d90949f03a73df434e64b0cb1f8a53b3e8a3068a48cfe105bfc"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-linux-x86_64.tar.gz"
      sha256 "ce45c1330f56c5690df617270a7aaa3a0e58c76de5eeaf281d12d7f35ec3a319"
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
