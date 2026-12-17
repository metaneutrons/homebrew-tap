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
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.23/aros-tools-v0.6.23-aarch64-apple-darwin.tar.gz"
      sha256 "7edcf01615bb0e9f5382c8a24b91fe61225f55521d46ee4e792fa7317051061e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.23/aros-tools-v0.6.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f50c047141082563ae46568811e82cd39b81ac8fa1acb8aef06c36da02dfacbe"
    else
      url "https://github.com/metaneutrons/aros-tools/releases/download/v0.6.23/aros-tools-v0.6.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5bcd91ed4953a22407f658da1362c08c2b15da5b072eb84428ef306255d43eda"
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
