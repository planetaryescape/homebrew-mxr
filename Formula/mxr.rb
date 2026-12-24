class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.387/mxr-v0.6.387-macos-aarch64.tar.gz"
      sha256 "c0574d6c7b375732dfa440a9b0dff209a32257238721ff195e32f4681516ea87"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.387/mxr-v0.6.387-macos-x86_64.tar.gz"
      sha256 "83f02bff4a93205e4a8da15d354eedc58fbbfcaa1850dc84ef243c6496c75522"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.387/mxr-v0.6.387-linux-x86_64.tar.gz"
      sha256 "3ca98f920b3cafa7601f78b6527e5ec288982e8f8b1bbd33041a5a37f9bd2511"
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
