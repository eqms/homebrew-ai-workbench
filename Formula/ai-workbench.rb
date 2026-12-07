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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.3/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "9261c58974af489027709967ab78d10171c625189638b08fcccbb511077b8df5"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.3/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "86064642b84ae668405a3b09ba1cec745915958f241ca078312b550682629232"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.3/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdf8cc8a257148ae4a3ba103ce71205feca634d9c401070210281f9ff53b6458"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.3/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b74e621c38eebaefa8b25106f95f77419bdd0865390c1a29c379d700d00dc0f"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
