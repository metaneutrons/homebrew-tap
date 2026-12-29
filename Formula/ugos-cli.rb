class UgosCli < Formula
  desc "CLI and MCP server for UGREEN NAS (UGOS) management"
  homepage "https://github.com/metaneutrons/ugos-cli"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.1/ugos-cli-x86_64-apple-darwin.tar.gz"
      sha256 "de39a0c57dac052d3f5552c0eb22b65b8a7e6945024cfb1db1b748f2b334dfa9"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.1/ugos-cli-aarch64-apple-darwin.tar.gz"
      sha256 "9d9a7fe225ea7d629fcc597ff2914bad7c5ef2bbf61c5fbf730bd8e2f243c99a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.1/ugos-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7afc5d3aff8c8b08bb727fedec95d59b805aab197452975b0b79de9e79573458"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.29.1/ugos-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b646ec4e69c5d7e40e66df73bcafcdcaeaf54d00ea188424a64db78a955acb63"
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
