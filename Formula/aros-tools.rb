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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.20/aros-tools-v0.6.20-aarch64-apple-darwin.tar.gz"
      sha256 "9ffd9980b68285a0b9aa2f5904fc7e43304acdd7719993ac1a750848e49bf6c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.20/aros-tools-v0.6.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5df9c27f55caf45fad462458358b4653167a356e63815038784f711a10d6d023"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.20/aros-tools-v0.6.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91f162529597d44e9832622dfcfacbd8f2f30acfe93ee49e46ce2e7453a9c4b6"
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
