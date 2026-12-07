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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.2/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "73b9051c74f71f14637689a66b76e0d3a18461bff2910117f768cdfa891457ae"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.2/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "e5ee207c673a8c8ca026af1fef4e23bfd48254a23b99c46500da35b23298deb5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.2/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "744440d305890bb0a5697f28ab95593fc4bb474ae2e26f959470a4441e48453e"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.2/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f151202a32df19d361d2fba06482c248753b34030d154e40dc6e74d44b3f9e3"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
