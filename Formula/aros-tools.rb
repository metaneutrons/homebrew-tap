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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.28/aros-tools-v0.6.28-aarch64-apple-darwin.tar.gz"
      sha256 "5662e60414e82d19a9c8c127a04bcfaede6f74b70b4a93577c26e648b9e0b6f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.28/aros-tools-v0.6.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f6c6a835fc8f4faf647e86a0b0f8792c9edc107a15b9f787fd8c5b7707edbda4"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.28/aros-tools-v0.6.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e881aefbc659d1f7820e7b07a969571e32dc4dd61cc6f9a5a9d7ff9336d127c1"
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
