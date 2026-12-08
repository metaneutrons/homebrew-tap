class ArosTools < Formula
  desc "Reproducible host-side build and development tools for AROS"
  homepage "https://github.com/metaneutrons/aros-tools"
  license "GPL-3.0-or-later"

  depends_on "cmake"
  depends_on "curl"
  depends_on "git"
  depends_on "ninja"
  depends_on "python@3.14"

  on_macos do
    on_arm do
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.18/aros-tools-v0.6.18-aarch64-apple-darwin.tar.gz"
      sha256 "4f06a6c7501e86e7b0a772c36874627368142444a29cd47c9ad29d6385af9ba4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.18/aros-tools-v0.6.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef35e64189ba60c6593a2725ce8d64893e8b013cc2ff8bbe178f18b8bce49ad4"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.18/aros-tools-v0.6.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97361e4ac716087526473e85740449179756413606bb70e64afe9e2dd21cd2a1"
    end
  end

  def install
    bin.install Dir["bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aros --version")
    system "#{bin}/aros-collect", "--help"
  end
end
