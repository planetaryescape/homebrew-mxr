class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.388/mxr-v0.6.388-macos-aarch64.tar.gz"
      sha256 "d5fd7cbe397b016dfd95d6ee2db7f94d2495a6a4255f209a4c8c71cec5a3b32b"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.388/mxr-v0.6.388-macos-x86_64.tar.gz"
      sha256 "d3841ce3225f04404a86e8e8bc05822b368b822ee6c4caaffa9028f12a3d57cf"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.388/mxr-v0.6.388-linux-x86_64.tar.gz"
      sha256 "09a3f81768e29d51b1affec51024dfbfd67f339cef9236183bb8531e7d53cb03"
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
