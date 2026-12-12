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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.21/aros-tools-v0.6.21-aarch64-apple-darwin.tar.gz"
      sha256 "27dab16ed71cf851942dc12668be4e76449ae5f3b57e454f777f24cf88f0317a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.21/aros-tools-v0.6.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94100bc00dd154e2b683db22d5e44ff65305402c42c21160ba205430d2cb3982"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.21/aros-tools-v0.6.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b176f4dd0c4ee9a2d12155f53eaae3d2a09fadb44a86b4d9816fbbeb6f5fbf9"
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
