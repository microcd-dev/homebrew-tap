class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.1/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.1/microcd-darwin-aarch64.tar.gz"
      sha256 "96d2cabc627de7fc13814336560e18711a2a0f657e2245f67e2e41c3c6e64039"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.1/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.1/microcd-darwin-x86_64.tar.gz"
      sha256 "c1c762a88ef128f0ff1394edac3fe4ca9b29acacfed2e12b9934ad01c3fcc74e"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
