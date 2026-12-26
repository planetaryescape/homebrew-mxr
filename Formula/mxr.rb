class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.397/mxr-v0.6.397-macos-aarch64.tar.gz"
      sha256 "8026bf5f7c8770420de25c108d0e2ba5aac2375b5312e7ac0100b0106b207e7a"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.397/mxr-v0.6.397-macos-x86_64.tar.gz"
      sha256 "6054668f1ccd9c89148b6a015327d8bbefd382c2f742e2023429375e32a21547"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.397/mxr-v0.6.397-linux-x86_64.tar.gz"
      sha256 "6bbb14eb4e41f8fb30487939d08ae7c6c2628c216057280cc6af5c5d14f0880b"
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
