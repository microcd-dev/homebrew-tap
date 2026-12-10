class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.43.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.43.0/microcd-darwin-aarch64.tar.gz"
      sha256 "bfd03ce40936fcbdf4a5b4dab2e441179f2f1fa1c68593bfda440808eb450f70"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.43.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.43.0/microcd-darwin-x86_64.tar.gz"
      sha256 "cb2c44c143bb18ed24e7b243aa971f58699b170e8016442db671ac67e53a898d"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
