class Microcd < Formula
  desc "Lightweight continuous deployment agent for edge devices"
  homepage "https://microcd.dev"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.48.0/microcd-darwin-aarch64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.48.0/microcd-darwin-aarch64.tar.gz"
      sha256 "9d285292185f2125337f2a67483eb55ab8dcaeef3b0052879cf39e00058e91cd"
    end
    on_intel do
      url "https://github.com/microcd-dev/homebrew-tap/releases/download/v0.48.0/microcd-darwin-x86_64.tar.gz"
      mirror "https://packages.microcd.dev/homebrew/v0.48.0/microcd-darwin-x86_64.tar.gz"
      sha256 "9381ce0919cff2023c79a0faddb6cf608a146af84af65ec95f3f49d1c334b60a"
    end
  end

  def install
    bin.install "microcd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/microcd --version")
  end
end
