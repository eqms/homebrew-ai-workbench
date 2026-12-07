# Homebrew formula for ai-workbench - Rust-based TUI multiplexer
# https://github.com/eqms/ai-workbench
#
# This file is maintained automatically by the update-homebrew-tap job in
# eqms/ai-workbench's release workflow. After each release it rewrites the four
# download URLs and sha256 checksums. Manual edits to those lines will be
# overwritten on the next release.

class AiWorkbench < Formula
  desc "Rust-based TUI multiplexer for AI-assisted development"
  homepage "https://github.com/eqms/ai-workbench"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "85d1a2b8235db5165506e521eb4e977b17ee35ab57f9fc9ede37ea3fa20666b0"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "fded8c4a6ce2527b7cb9203b34d6dac8d2c2fc5633ed06e718ab356479315b79"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05be9473717a327c0fbdefed8f0abf8a7bb87af0b0be9678ff442c5ce995ef5f"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6db30c40a4ddebe2a4e9102c388293787e420d8eef3660293bb2acacf2d15e7"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
