class UgosCli < Formula
  desc "CLI and MCP server for UGREEN NAS (UGOS) management"
  homepage "https://github.com/metaneutrons/ugos-cli"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.0/ugos-cli-x86_64-apple-darwin.tar.gz"
      sha256 "552d1b569beed343e298f1ab31dfcebec2555b87e72fd75a6f1269b1beac86d9"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.0/ugos-cli-aarch64-apple-darwin.tar.gz"
      sha256 "0df275d579f12d25c338985d5e228a9b2782efe85288f1a6e627518be08d5633"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.0/ugos-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb2c1cbe38dbd0d6b3e60b278613684e22a606978be745bc2d64ef6544372449"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.0/ugos-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7fe2187835f22dbd52c27f898c2818442442d80bbf2a99b6482b43bbd6ae781"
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
