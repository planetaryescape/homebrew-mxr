class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  version "0.6.329"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-macos-aarch64.tar.gz"
      sha256 "e20dd83c2dc5c5660f8956a169d8590e46313a0a7203dd165f21b05dff0d72d8"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-macos-x86_64.tar.gz"
      sha256 "e7d4bbb764b07d08631356e8d88c508b2dd1d155f2f35dff3bfa548ce813e6c6"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-linux-x86_64.tar.gz"
      sha256 "74ab5e112382292495c8864fd74f8c85a19922f5bbe6e2767051a601b8ef0cc1"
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
