class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.379/mxr-v0.6.379-macos-aarch64.tar.gz"
      sha256 "5e499ed2bbb4c4bc7d285372c8c95c2de4d0006e3462c40edd0fd2efed70e13f"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.379/mxr-v0.6.379-macos-x86_64.tar.gz"
      sha256 "56576ad0aa6099a8f342605c0dd7b374f504a0f266864a33f4162db1700e8679"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.379/mxr-v0.6.379-linux-x86_64.tar.gz"
      sha256 "c9c9c3c7f105e9f02467260eabfbde17f2bdb7e75529813651f8e07809ff78d9"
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
