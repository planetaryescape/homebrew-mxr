class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.406/mxr-v0.6.406-macos-aarch64.tar.gz"
      sha256 "8847c55cbdbe21579a2dcb730ffc49050f415817f275e518e283e9633e5612c9"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.406/mxr-v0.6.406-macos-x86_64.tar.gz"
      sha256 "2bb87bc445eff89faf844ea086ad74f68e7d038c97bb9ba859897b3040254b39"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.406/mxr-v0.6.406-linux-x86_64.tar.gz"
      sha256 "441c9b319ab55b5f1c7a0560fd799fecb02250db4738c9901e9ab52dc96796ca"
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
