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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.22/aros-tools-v0.6.22-aarch64-apple-darwin.tar.gz"
      sha256 "9c38d6de67a65f5a138f5d6b414238a541312b9cd7f6642539727c28142b260f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.22/aros-tools-v0.6.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fe55b65bb2e15fc68a926e5c621d9b372ff0660a80fef14ec8bba88ac1782be"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.22/aros-tools-v0.6.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9b5bb4f665905a72977ed6cd76fac1f8ccd5315240916945e0de39ff5cc5360"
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
