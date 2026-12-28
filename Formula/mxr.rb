class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.410/mxr-v0.6.410-macos-aarch64.tar.gz"
      sha256 "394fa5ca59fa51d7782631a205f6fd70ebade62c1d880f19f63591e004c557a3"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.410/mxr-v0.6.410-macos-x86_64.tar.gz"
      sha256 "9bc7acf19b6aeee0c2e56c316a4daef4f91a0aebc09934bd659fd8f46fe4403f"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.410/mxr-v0.6.410-linux-x86_64.tar.gz"
      sha256 "ec45265123813fa7b36b0b5946145e7f8c8541dc913830edf5ad0bc4eec2b88d"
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
