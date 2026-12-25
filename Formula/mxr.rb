class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.396/mxr-v0.6.396-macos-aarch64.tar.gz"
      sha256 "790227436a2406db5b88f59d2ba571ab3f137eb2b5ddc03477329c2741c6ec43"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.396/mxr-v0.6.396-macos-x86_64.tar.gz"
      sha256 "87bb2255c7a2e211aeaff89041488060ae537bedb35c993a24de6f28ebe83322"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.396/mxr-v0.6.396-linux-x86_64.tar.gz"
      sha256 "e29ae4f498ee74d370a31bf419a06215a6804002ba70e4a1356094fcaf2790e2"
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
