class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.383/mxr-v0.6.383-macos-aarch64.tar.gz"
      sha256 "7062655d87ce2fd8e90f3499c4bfeb7a42e09c0228fbe3d208faa80992e30751"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.383/mxr-v0.6.383-macos-x86_64.tar.gz"
      sha256 "ae1d9e8e1c88f900a4334e911c90bff2f5a198b9fd79b8bb9b671998209f2d0a"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.383/mxr-v0.6.383-linux-x86_64.tar.gz"
      sha256 "ee3beb5e01cf866494fcba7a76104b4081d47febb43e617b2a2add6676872a88"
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
