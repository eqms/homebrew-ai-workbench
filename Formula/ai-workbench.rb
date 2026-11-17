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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.18.0/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "5469109d99d55f6e4bf0790b2691edf482011f84aaaeb55b2c83d021816823fe"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.18.0/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "b2b37093cae0bcd67aa52cb688b99579e624dc9ce384e864fc995e024f880e47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.18.0/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7e97aacd6b6c27152ea575dd1ba95e347a27adb34072abf2671601ecd20738b"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.18.0/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8025664dd21ede2f2812b03e203b00b3ae2535b3e84e1c286cf561fb44a1bd6b"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
