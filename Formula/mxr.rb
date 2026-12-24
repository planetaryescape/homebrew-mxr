class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.390/mxr-v0.6.390-macos-aarch64.tar.gz"
      sha256 "5360938b743177dceada056bb3ff3b068952d83ef063156002abc853130cd943"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.390/mxr-v0.6.390-macos-x86_64.tar.gz"
      sha256 "a38117970820d0541bf0cc3ccda8c726667b32cf3ab6904fddda49f3c8e1ec78"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.390/mxr-v0.6.390-linux-x86_64.tar.gz"
      sha256 "d6b55c7bed3c7cb3a7b05fdc8630df9c021757e6c1784ea8ec5b8b7a349af4d3"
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
