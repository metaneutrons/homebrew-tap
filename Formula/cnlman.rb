class Cnlman < Formula
  desc "Click'n'Load receiver and decrypter with pyLoad hand-off"
  homepage "https://github.com/metaneutrons/cnlman"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.1/cnlman-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "9030572f6a75a6f001e563b2dea843c9fa27502455fffd99f9a02ca107ff6419"
    else
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.1/cnlman-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "fee4b6183054b4f378a3e19cf54aa312af6d787fb5b4f175227631a8ec022823"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.1/cnlman-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3079f01d3cd5b0c6441cc03d8eba534bb5c5d9d002b2f14d6a70002420bfc841"
    else
      url "https://github.com/metaneutrons/cnlman/releases/download/v0.3.1/cnlman-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b02f1fd85921540cc615835847c959235c074ca189faa6a1e2f1c5874c7242dd"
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
