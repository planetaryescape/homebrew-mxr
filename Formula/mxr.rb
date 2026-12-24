class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.381/mxr-v0.6.381-macos-aarch64.tar.gz"
      sha256 "e7e31c66bb60b3e81343e72d03aefd3f06d088064e31280c5986af4c73feabff"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.381/mxr-v0.6.381-macos-x86_64.tar.gz"
      sha256 "9edac26813417b93296332820a4a5a761c66f2ad1e508923b5ab6aaeafdb534a"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.381/mxr-v0.6.381-linux-x86_64.tar.gz"
      sha256 "3e1d98817dce81473fec9976eaef2b9cb832790d879a9fe44d402f2641c3c60b"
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
