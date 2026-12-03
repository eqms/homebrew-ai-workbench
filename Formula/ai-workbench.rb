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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.20.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "207eb9b77f611511f10f0946724781b9cad6f05fad0f509b2546833446a8b13b"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.20.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "d9553c60b11f4e85a1bfff7ad9df0db3766a0805108a58669756ce239d4126f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.20.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3844af1d1da22b0540dbf7660803c9ac821f3214ee2d55be5adffa48b4e7fc0d"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.20.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "943c6f515f0851be27c808fe06e84fe3fd6a9e973c5afbf1d914aa2231589a3b"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
