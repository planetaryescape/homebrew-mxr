class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.394/mxr-v0.6.394-macos-aarch64.tar.gz"
      sha256 "b65c3310d19f7c8f5714c2dab2945de6dbba059cf6c47e9c6c930f7ccff5a13d"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.394/mxr-v0.6.394-macos-x86_64.tar.gz"
      sha256 "c0d9a726792c724b525f9dd9f4c335ec3f3eb797eec823d48312d9a7da37cc03"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.394/mxr-v0.6.394-linux-x86_64.tar.gz"
      sha256 "431124f5b2d0e0e249758a45fa15d4a3ebea3e0d041fa9aebf6cdb372f6f5374"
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
