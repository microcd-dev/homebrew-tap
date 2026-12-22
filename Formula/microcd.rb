class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.45.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.45.0/microcd-darwin-aarch64.tar.gz"
      sha256 "f8ea37239937e4a798527f97f7ce2975bda8b04df8ef80d8bf3a6478ad419e12"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.45.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.45.0/microcd-darwin-x86_64.tar.gz"
      sha256 "55d345593a07b461a10b384bec6d894e87c3d1ec8fb8838a00d5ca08a2611d4c"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
