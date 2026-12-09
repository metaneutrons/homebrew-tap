class UgosCli < Formula
  desc "CLI and MCP server for UGREEN NAS (UGOS) management"
  homepage "https://github.com/metaneutrons/ugos-cli"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.28.0/ugos-cli-x86_64-apple-darwin.tar.gz"
      sha256 "aa7da9c6866e87b695a5f78664ed960a7ae49faaf0903125d5cb15ec0197839b"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.28.0/ugos-cli-aarch64-apple-darwin.tar.gz"
      sha256 "956875068877d15dee6795df2b539ced41531def3b2cbdcefd401742e8649c04"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.28.0/ugos-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "feadeb9d95b21a05c388f52b3f7a8691b7d8e6c1694329e3180dd7ef92c00f6e"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.28.0/ugos-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "392dd0d33534de38226df0538b5ee5c23cf60cbcd04302eeb2333002eed35d6c"
    end
  end

  def install
    bin.install "ugos-cli"
    bin.install "ugos-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ugos-cli --version")
  end
end
