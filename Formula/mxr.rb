class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.395/mxr-v0.6.395-macos-aarch64.tar.gz"
      sha256 "971a9574cb8b2ca6bc6fe368559320794634a6df7162da727a39882bdcea6471"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.395/mxr-v0.6.395-macos-x86_64.tar.gz"
      sha256 "8d5827d48ec6fb094bc557dbfae7e9b216a16309cf8691e903f52d1f91814e14"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.395/mxr-v0.6.395-linux-x86_64.tar.gz"
      sha256 "a9f699ea6c69136e80282fb54984700da1b23bf84f5f039ab9dec40673e7dcbc"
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
