class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.372/mxr-v0.6.372-macos-aarch64.tar.gz"
      sha256 "6acde172011439be781b3ccba887d3ff6a8fb867f0f05a449d3a7da51a6f3ef7"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.372/mxr-v0.6.372-macos-x86_64.tar.gz"
      sha256 "1065508dda01a457b08b48f3da61bbfdb26fe1baec187e9861a843ac7b51744b"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.372/mxr-v0.6.372-linux-x86_64.tar.gz"
      sha256 "135cb215e11ee1621b1fddb9cba29b8a9ca93ac28f9ffb9f4dacd05790cd3b10"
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
