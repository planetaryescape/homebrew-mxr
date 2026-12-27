class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.401/mxr-v0.6.401-macos-aarch64.tar.gz"
      sha256 "48bb59fecd549817ff172fa8e9c987d8a0095417f284ae5e8cc64507392dd458"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.401/mxr-v0.6.401-macos-x86_64.tar.gz"
      sha256 "93369287f34351af2e0485612304cc377c57c3a42e835ae5afe3088eee404ef8"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.401/mxr-v0.6.401-linux-x86_64.tar.gz"
      sha256 "5f4cdd569e637b0e3602d7368ef9a50139d99a41ad97aeca5ac17c9e5df7e5bb"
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
