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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "adc8c46cfd44eb1f0967cd4b0c2adaafebd862a6fb83f009a889d65150b47daa"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "5d7795b3d5be9ecb118e5f9cbe210605a294cba9f5d232530ea451db2dc012e6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0be4d625ebd97f8f08b9e81d4f4bb14898e2153a134b37fac5ef1744007e7af"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36f33bd1ce74ecc2f02655fc4aa8fadf7711b7d934534f2084825d454cca7bc7"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
