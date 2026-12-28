class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.49.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.49.0/microcd-darwin-aarch64.tar.gz"
      sha256 "de88e26955aed06db093745eccec0aad2a9857f1d4fd6b1c5f8e5ccb291306d8"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.49.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.49.0/microcd-darwin-x86_64.tar.gz"
      sha256 "b532d0d7c8b64fbbc97b325246b266c2d824988d2df88fbb331e270129e18ac6"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
