class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.398/mxr-v0.6.398-macos-aarch64.tar.gz"
      sha256 "7a3d86728cec32ef2cfb42c69a5bd11bac49c1425a0f74a0fc06723c6aa0c1ce"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.398/mxr-v0.6.398-macos-x86_64.tar.gz"
      sha256 "e1987977cebcb59c4cbc84109b7d46a8a7492de21f0cdbf15ef95ef850ef2f48"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.398/mxr-v0.6.398-linux-x86_64.tar.gz"
      sha256 "8c5392ef253e7a4a28f33e11d287324767255f0e6985396e5e3dc537833e49f5"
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
