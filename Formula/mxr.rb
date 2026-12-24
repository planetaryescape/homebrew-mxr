class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.392/mxr-v0.6.392-macos-aarch64.tar.gz"
      sha256 "4ff59e472371d9416070b8e92d24e4dd56928ccb9efcf8c2bd59d6c69b81adb0"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.392/mxr-v0.6.392-macos-x86_64.tar.gz"
      sha256 "c87837d14bb37809b9d47e61dd1f577aa1b355d8f13c4823ccb9f0c163c6c46d"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.392/mxr-v0.6.392-linux-x86_64.tar.gz"
      sha256 "193c5a70760e12172f72df0a3f0c2422412a221279ac8609e57549fc57d90b02"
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
