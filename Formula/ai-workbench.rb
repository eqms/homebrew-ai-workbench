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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.21.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "e4a920c8c2b0593846b3070725ba53f99ab2ef16517e09779e818993f16a5f59"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.21.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "fc86e1dc8567aa7afadb6f1a6db3ddc68094e72342aeacd03e179a7b0a6cfb8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.21.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b69510847d3b0a72799c791aa143fd9f3f4fabbfa23215aa2979a69099c58e4"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.21.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c27377d5b58bfd41df4fecb213ddcb85c1047e1ebaa2b655745bdb45e7f0282a"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
