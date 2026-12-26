class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.47.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.47.0/microcd-darwin-aarch64.tar.gz"
      sha256 "63dbd4bc800f4a21b79febaa577952e75f1c182f57acd095c68f1f882e714853"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.47.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.47.0/microcd-darwin-x86_64.tar.gz"
      sha256 "267eb7770a9267b6c4f05dd4b25f2dc047b56d4835001ad9fcec022fbc4c14bd"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
