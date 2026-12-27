class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.400/mxr-v0.6.400-macos-aarch64.tar.gz"
      sha256 "fea646fd90c9826287219840ea196744d39d9aef971d43939be715c236586aab"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.400/mxr-v0.6.400-macos-x86_64.tar.gz"
      sha256 "61370dd2afc8030cea0b87765f72f019976e228f5bbe9c8f12cc5d9fbd7288a4"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.400/mxr-v0.6.400-linux-x86_64.tar.gz"
      sha256 "e0f0a207f5f0a256ee6bf6db9fe3c322ef87e3217f362e03f64dd339f55a4220"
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
