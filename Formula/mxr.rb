class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.380/mxr-v0.6.380-macos-aarch64.tar.gz"
      sha256 "d36b0326b403036537f0897de9376c94538d7d11167beb003c07e3e06e60026a"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.380/mxr-v0.6.380-macos-x86_64.tar.gz"
      sha256 "7a923781952c90afff608545613d04af0985f5e57caa3cf45195b28e1a5db980"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.380/mxr-v0.6.380-linux-x86_64.tar.gz"
      sha256 "2fdf1cb8c870fb1fa65e3d15324a6a0fd911d1d37c343308a30368251580f663"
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
