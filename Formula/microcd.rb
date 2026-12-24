class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.3/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.3/microcd-darwin-aarch64.tar.gz"
      sha256 "efea5b290accbc58774de0973c91a1f321a3bb74ba8e7095f14452d164f527d7"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.3/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.3/microcd-darwin-x86_64.tar.gz"
      sha256 "81c1e96bd15fcca1cdb311102879d93970d2485246599fb630c6480663096ed4"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
