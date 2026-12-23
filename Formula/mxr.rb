class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  version "0.6.366"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-macos-aarch64.tar.gz"
      sha256 "b1a69474a20b24a1aa18a2ef703a8dceb771aa4a26f91828203b344cd719df85"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-macos-x86_64.tar.gz"
      sha256 "4fb29e9d79181e3250de75c55492eeff4b6fa33e61b9673dd64daebcb9790754"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v#{version}/mxr-v#{version}-linux-x86_64.tar.gz"
      sha256 "75a624b4993c05d0e29c4fc022886bab70e7aa1c4e5a04fd3aa4e80f8e6e23aa"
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
