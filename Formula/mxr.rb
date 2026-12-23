class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.371/mxr-v0.6.371-macos-aarch64.tar.gz"
      sha256 "723a470aa1acb503c6d98e5c3269c0c4e9a11c0d7ebb2eef116fb5cc73c5190d"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.371/mxr-v0.6.371-macos-x86_64.tar.gz"
      sha256 "bbbf6bfdc2332b69769bae16e2119800b80221bd0d8a1d9ccd9b374b5606fb74"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.371/mxr-v0.6.371-linux-x86_64.tar.gz"
      sha256 "d3140acecaa17de38134e448b8b5a5df4fda7a511006cb2d0fc7787c0275e672"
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
