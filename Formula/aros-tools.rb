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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.25/aros-tools-v0.6.25-aarch64-apple-darwin.tar.gz"
      sha256 "0601fd9f014e7624425f26e29db5671d4ddc8107de64052cee33252333d0481c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.25/aros-tools-v0.6.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "617f50b5c8f55fbba91be754884998cfbc1542d41d3ea2443f3fb9723ca713b2"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.25/aros-tools-v0.6.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b1f36acb700ea1d286b357763cb1f046a602f8840e5553cabd6f72edbde22e6"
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
