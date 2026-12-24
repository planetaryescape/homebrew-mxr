class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.391/mxr-v0.6.391-macos-aarch64.tar.gz"
      sha256 "66458232131bdf8c6ef9abc355161264d84ac6ec921c5dd324e79d73a04c7a71"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.391/mxr-v0.6.391-macos-x86_64.tar.gz"
      sha256 "0c5f2688a84175fb8c4a08088d6d4c2f64ba46c00519bfedc5bbadb51547aa91"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.391/mxr-v0.6.391-linux-x86_64.tar.gz"
      sha256 "c4e0cf1ae5153fcf46eb3fccf1207b353e9a3d5c66313e872a8881d58dd11a8d"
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
