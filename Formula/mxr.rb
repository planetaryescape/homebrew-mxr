class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.376/mxr-v0.6.376-macos-aarch64.tar.gz"
      sha256 "c7067803312bf7987e0eb6ac3ce2b974c159565ef1592fe9a8d07c2994a87bbb"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.376/mxr-v0.6.376-macos-x86_64.tar.gz"
      sha256 "6912d80a579da323bb0da216f9307259be73ecc89e3c928d3a95a7c9ba0a5df7"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.376/mxr-v0.6.376-linux-x86_64.tar.gz"
      sha256 "c816f29d9541927dde54b577d465fca503cc27aebf4108a70407082e4c22010f"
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
