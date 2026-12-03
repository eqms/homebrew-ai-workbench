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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.22.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "c310fb3d1a54dc70209e8fc3c6e709fd94b0e50ed972bc1edbb306afda5077f6"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.22.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "a375976d77a9bfc40f19efa72b8eaee85b038f47007d43a784ab880f60d1c322"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.22.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1deaa1e4a13c111d0b6157558f51c38b08f8e1d08f13ec07fbf94c571945376"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.22.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2afbc4265656840d78386ba2cbadedbaaf5c1caeee0e841a2521b45f6a990c03"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
