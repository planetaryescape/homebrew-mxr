class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.407/mxr-v0.6.407-macos-aarch64.tar.gz"
      sha256 "8ce51607c68de02e5ba68b3c3d5affe8af1b8801c144e6a6123fbd712e1a0f6d"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.407/mxr-v0.6.407-macos-x86_64.tar.gz"
      sha256 "92af68b48a244d69f3f3536dff41fbaa05d82c84c8e1fa9fbe104dc2344ecaee"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.407/mxr-v0.6.407-linux-x86_64.tar.gz"
      sha256 "4d7837a095b11252a663d4f177da4909d70a20d93d8c888c955c00bb37287f93"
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
