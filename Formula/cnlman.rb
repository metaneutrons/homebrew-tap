class Cnlman < Formula
  desc "Click'n'Load receiver and decrypter with pyLoad hand-off"
  homepage "https://github.com/metaneutrons/cnlman"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.0/cnlman-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "a1225b9e3b47223670960728c58284166827ed4ade3e108f70cddd928b31ecbe"
    else
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.0/cnlman-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "01d21709cf607d1ea1478c7ddf9e4f7d7d793e7cd159e9c3f121c3a933ff9b99"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.0/cnlman-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1bc24fd0ab2785b1a54746162e27d06e8fae6cce532d21fd2c40dce7e3d9ac2"
    else
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.0/cnlman-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "149242cf5d4a63156a4bbae2d542f0f772329ab13d74c6ab154efffbab790176"
    end
  end

  def install
    bin.install "cnlman"
  end

  test do
    # The binary reports the release core; a prerelease tag carries a suffix.
    assert_equal "cnlman #{version.major_minor_patch}", shell_output("#{bin}/cnlman --version").strip

    jk = "0123456789abcdef".unpack1("H*")
    crypted = "RnATJ+qxAkpHoFYfjZKfGIoMKq9yo6hLgc5BX1Qe/6qUNj/2AN1z0oQMNXP9K7qwLHW2sRDDJb8R3VaX/+cC8Q=="
    links = shell_output("#{bin}/cnlman decrypt --jk #{jk} --crypted #{crypted} --format links")
    assert_equal "https://example.org/smoke\nhttps://example.org/test\n", links
  end
end
