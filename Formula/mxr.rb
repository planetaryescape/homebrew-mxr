class Mxr < Formula
  desc "Local-first terminal email client"
  homepage "https://github.com/planetaryescape/mxr"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.399/mxr-v0.6.399-macos-aarch64.tar.gz"
      sha256 "c3cf90d0d484d437ca2fe6d05553b20fc16a8f9064ef10210b1d43d91e24c24c"
    end

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.399/mxr-v0.6.399-macos-x86_64.tar.gz"
      sha256 "b28a6cd70b53c0ea4e9fa9031816149d86b4ce373b17829f60efdff1d720c591"
    end
  end

  on_linux do
    depends_on "dbus"

    on_intel do
      url "https://github.com/planetaryescape/mxr/releases/download/v0.6.399/mxr-v0.6.399-linux-x86_64.tar.gz"
      sha256 "4a907ffda7ea2c45ba8dbdd0b1b51444b266a51bf68ddf9bdfb98a8dcd47eb2d"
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
