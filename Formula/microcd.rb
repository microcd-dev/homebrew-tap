class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.2/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.2/microcd-darwin-aarch64.tar.gz"
      sha256 "fb1417afd7c696e21ca2427f963e8ddbd342415dd2ca964a8dc0af32893cf67f"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.46.2/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.46.2/microcd-darwin-x86_64.tar.gz"
      sha256 "98addbb8581aea4404afc23e62298da008d0948b0b6d7a5d9e3dfc4838be669f"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
