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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.1/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "303794c4c019284d35cdb8860701f5fe9ff2f77e45f549f2bbf0f9ce6645a861"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.1/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "bdf078bd280bb4030656533f4dfb059fb086c1d4ffbd914fac18b7d3380648d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.1/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c996eadcefcca6ba80967d8c0ab2ec52db83187632b1322f7f31bf4e159c2b9"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.1/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8af1168a29c7fe286a6b28328950ddaa4567bf521e6ccc155d872fa11c737c29"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
