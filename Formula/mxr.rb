class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.402/mxr-v0.6.402-macos-aarch64.tar.gz"
      sha256 "959b41160829ca21212aebf9cc40225af2cb47a4fe76443f600c14cfd2be1dd9"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.402/mxr-v0.6.402-macos-x86_64.tar.gz"
      sha256 "548ffc70f6a252153483e526f2b07ab948c4b1e5e10ba98cc5ee3780be687552"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.402/mxr-v0.6.402-linux-x86_64.tar.gz"
      sha256 "acb4cd9efc7d85fb457a677dcf0be7fa14cbe5384ca67ccc25b93a2c583e8995"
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
