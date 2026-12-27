class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.404/mxr-v0.6.404-macos-aarch64.tar.gz"
      sha256 "5e900c52aa9cae2e4f6853a0c0fdbd7a83f33f175ce48d4a859ee69c2a438949"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.404/mxr-v0.6.404-macos-x86_64.tar.gz"
      sha256 "5427494a1a8f9686355937863fc32912977943cf290a843cba8be8cbf65c421b"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.404/mxr-v0.6.404-linux-x86_64.tar.gz"
      sha256 "1b8ee2190e68f2a7787a187e5f9347fef0f10589035566b183c289e9384f16ac"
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
