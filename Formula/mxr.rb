class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.374/mxr-v0.6.374-macos-aarch64.tar.gz"
      sha256 "26858038d16d7f409c0a8f37bfe70142e6f32b70cb14eab0076cb816d0b4d581"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.374/mxr-v0.6.374-macos-x86_64.tar.gz"
      sha256 "881d9e38796a9bb8741e7840467343fe7618f617269d69ec80347d221749e159"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.374/mxr-v0.6.374-linux-x86_64.tar.gz"
      sha256 "0aa87764d79d9774a20d3bf65e8debce24ca62b0b32bbba112780317242e1fd6"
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
