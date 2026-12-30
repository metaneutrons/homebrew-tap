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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.29/aros-tools-v0.6.29-aarch64-apple-darwin.tar.gz"
      sha256 "a08d99db929334db23bdff04947d07eaa63e24cf121e70c33f4c34651aeede48"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.29/aros-tools-v0.6.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a336d2ec4d0a92eb28d443fe1661d83f3b35873e7c99e954a71dbfc296f457f"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.29/aros-tools-v0.6.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "763f050499d013f4980896758a0600d908ac55f0a3b899fc113927e5ce7f1d05"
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
