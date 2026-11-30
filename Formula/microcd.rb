class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.42.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.42.0/microcd-darwin-aarch64.tar.gz"
      sha256 "bc1ab3e81810eba7caf1d9224699b8d9a2b038d44583a2d3902855d45d99a10c"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.42.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.42.0/microcd-darwin-x86_64.tar.gz"
      sha256 "a8b9c6a0ab97be1ccf7fe57b4025094bfb5cb645e23272fa7cd0868e6055e20b"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
