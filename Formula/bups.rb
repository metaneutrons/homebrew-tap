class Bups < Formula
  desc "USB print server for Brother PT and QL label printers"
  homepage "https://github.com/metaneutrons/bups"
  license "GPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/metaneutrons/bups/releases/download/v0.3.6/bups-0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "f6429d261bba46da8be1cb7b4c4a969b4f2530ee63c670a15d0fd4375f20c0ce"
    end
    on_arm do
      url "https://github.com/metaneutrons/bups/releases/download/v0.3.6/bups-0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "304c20862cb6333e48a52563833c2535b7c2bd9006333265b883acad0094cca5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/metaneutrons/bups/releases/download/v0.3.6/bups-0.3.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cff6b66a17e9fdda2d90149a9ac708cc8cfb1881638b8f7230b281cf0e4db8c5"
    end
    on_arm do
      url "https://github.com/metaneutrons/bups/releases/download/v0.3.6/bups-0.3.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4b3f24182f78adc36128ba8180ff889096518f9160aaf58ea3c62bd60f7a559"
    end
  end

  def install
    bin.install "bups"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bups --version")
  end
end
