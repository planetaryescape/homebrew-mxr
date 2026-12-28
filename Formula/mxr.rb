class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.408/mxr-v0.6.408-macos-aarch64.tar.gz"
      sha256 "bbe96cbece4a158a1536af9c47b1d250597c20b8305dd10d0267d07d3bd3db55"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.408/mxr-v0.6.408-macos-x86_64.tar.gz"
      sha256 "8bcf67d3576cd694d25b7a2df338c0a37874f46065dd1ea145cf4f3e99ebb060"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.408/mxr-v0.6.408-linux-x86_64.tar.gz"
      sha256 "b84675e7a0956d634afc9851d0d54f703c135c9b3ff07a74d63252f37cf6e9f4"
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
