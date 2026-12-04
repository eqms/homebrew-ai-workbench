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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.24.1/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "2b0fd9ff2eec4c9c05e296f0848d4227feabf232771da373f2a7aa027b0b23d4"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.24.1/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "6306a86cf07bd0b7c4a5f8a6db19f8c3ce091aa7e6401cef5ebfc4c6edaa8e52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.24.1/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81a88ca332c85edd86e4c765c4d512016dff53262bf27475f7b47d68e1e484e6"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.24.1/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68db8ba1fa056ba87e0619915349e20a1e263f00b93358b1c2a5ee8dc1bbf12a"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
