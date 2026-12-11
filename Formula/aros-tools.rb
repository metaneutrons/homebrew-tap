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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.19/aros-tools-v0.6.19-aarch64-apple-darwin.tar.gz"
      sha256 "3fe87070ba96698e4997e0c9258fb6ce87e5cf6d0301eead92e4afebcd43c8c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.19/aros-tools-v0.6.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14585a56bd4cfea3316e8ade53b12dd1179fa36bbc993200e0be0e3add9b649e"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.19/aros-tools-v0.6.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3c9761d648562b856767b17bd82b5ecc8f9c42152a6e9496b80c25be8f16d74"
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
