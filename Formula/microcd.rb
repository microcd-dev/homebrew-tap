class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.0/microcd-darwin-aarch64.tar.gz"
      sha256 "7d8836580ae83f25e17997093cd4bd9b90604edb34ee558559bbfa4ad96b3050"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.0/microcd-darwin-x86_64.tar.gz"
      sha256 "c75c22d20445973fe41a346a94adf0a6cf745823107330ea263a7fe1c490e8ea"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
