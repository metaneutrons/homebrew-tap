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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.30/aros-tools-v0.6.30-aarch64-apple-darwin.tar.gz"
      sha256 "30ece71db6e595b51429580437c4508fcd8fedecf828a101d1c6fd2d1786fbb1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.30/aros-tools-v0.6.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec9526e9a8fb27fb0b07e96fa039551bec4ca35799f15e384f77b01a99421455"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.30/aros-tools-v0.6.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e010d8cb97d7bfe59039a9b48c2a723183080a6ee5c6ccbca6dc45152d750aea"
    end
  end

  def install
    bin.install Dir["bin/*"]
    prefix.install "THIRD-PARTY-NOTICES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aros --version")
    system "#{bin}/aros-collect", "--help"
  end
end
