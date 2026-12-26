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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.27/aros-tools-v0.6.27-aarch64-apple-darwin.tar.gz"
      sha256 "88068949e58574d99562537d000400c6da054f885f4fcce85d84838f7b060188"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.27/aros-tools-v0.6.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78560a52df5a5ff29de9093ab2566a5f280369910774169d459c82b6b92d45cb"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.27/aros-tools-v0.6.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c97cc71181201e23f37ae1519c4823eee073bc9cda5a031002c1c050a3377b15"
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
