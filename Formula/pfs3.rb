class Pfs3 < Formula
  desc "PFS3 (Amiga Professional File System III) tools"
  homepage "https://github.com/metaneutrons/pfs3"
  license "LGPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/pfs3/releases/download/v0.1.7/pfs3-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "9afd9771f5ad2de9f9214076874fc314fecba19a451457134000b3731873516a"
    else
      url "https://github.com/metaneutrons/pfs3/releases/download/v0.1.7/pfs3-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "b64947aeef94478074820c8e42bb4e4b680c35135768fc986bf77fb761961560"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/pfs3/releases/download/v0.1.7/pfs3-0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26483dc8664029cbb4855ff11c9a529af3ffc0ecd4417f8304a1180ebd955b23"
    else
      url "https://github.com/metaneutrons/pfs3/releases/download/v0.1.7/pfs3-0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7e6a41aea7d23c791eacdc10e9873677f219dc9db08fe483a976fa91723ff9dd"
    end
  end

  def install
    bin.install "pfs3"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pfs3 --version")
  end
end
