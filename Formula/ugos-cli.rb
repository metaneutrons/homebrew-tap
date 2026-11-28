class UgosCli < Formula
  desc "CLI and MCP server for UGREEN NAS (UGOS) management"
  homepage "https://github.com/metaneutrons/ugos-cli"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.27.1/ugos-cli-x86_64-apple-darwin.tar.gz"
      sha256 "2ad074cd0c0bf2348f43228d86b5da6ff704b0f8bcdea723f06a7985acf5d76f"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.27.1/ugos-cli-aarch64-apple-darwin.tar.gz"
      sha256 "9537fbdc9404ae504d24285548e5118ecd0956597b8003b6dc069d56cee25a59"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.27.1/ugos-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c24f5f3a9c7fe93c4cb2e0a48d114a2a3258bb3196d0b90143356de8e8eb6703"
    else
      url "https://github.com/metaneutrons/ugos-cli/releases/download/v0.27.1/ugos-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9a5af6732e826a34742bdd876d34a27088b57eddc220c207ab8cc49501548df"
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
