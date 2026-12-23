class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.378/mxr-v0.6.378-macos-aarch64.tar.gz"
      sha256 "ddbfedbc1bab177163c76dc02fa01dba62a7c06aa9c607b8ab7a04b6f3e58841"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.378/mxr-v0.6.378-macos-x86_64.tar.gz"
      sha256 "c9eb95817e09e5fb4e7c98968718988aa115e689950635add83aca93959d37ca"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.378/mxr-v0.6.378-linux-x86_64.tar.gz"
      sha256 "e800b99c213f14cbf8c7b9d4caafd76eb4558b16946744dded4d22da5b721697"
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
