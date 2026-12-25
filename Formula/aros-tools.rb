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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.26/aros-tools-v0.6.26-aarch64-apple-darwin.tar.gz"
      sha256 "fa36e61e1f5d078bc1627c57e992d32f2aa5dc41f0049b30a99b74eedd61deea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.26/aros-tools-v0.6.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59c2bb991eba978849c0cd50cdb7fa18e7a5c384bd2010dac9f611ed3264921b"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.26/aros-tools-v0.6.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19781886e8774057e4e00b10b3b8c6fa00582d4712e85208a98fd07ad90f6ddb"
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
