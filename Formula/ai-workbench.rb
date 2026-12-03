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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.19.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "0f4cd94d7c787c48d7081e8aafd4a37f726b1679342e6e5c64572bf405fbd6af"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.19.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "ee4e6cb91041e29901682315a4014c265cd430390eadb6162390f8bf6591fff2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.19.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37ede872dafdf32740a147f72fb136a2dfc72dd4a15733bb609477d5f5ca7917"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.19.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10aaba53f14eb8dc28c7d6c5c56eefb9984809f2b7fcedfc21a2dce187bd0b0c"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
