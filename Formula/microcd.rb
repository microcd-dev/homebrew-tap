class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.44.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.44.0/microcd-darwin-aarch64.tar.gz"
      sha256 "f93fe3fd3afbdb315b885369f09f43b2697fd8388706042379006312552f17ee"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.44.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.44.0/microcd-darwin-x86_64.tar.gz"
      sha256 "f883f56cc72a29443c16109a810a208e9fd296d681cb58c95abfa435fbb115b2"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
