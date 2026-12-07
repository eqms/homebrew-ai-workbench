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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.4/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "33d85edf3e18922a0b334949d815fbd5bfd37d8d21d88aa1fd58069663a89363"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.4/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "ab4dd48f99649e3d7aa9ac67a864af96b07fdf67f709344e8e299e28efe1e3e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.4/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6136abe4b59cadc7ce803f2e1668a9b8fc8343af97f244a8aae4cd2fd81960be"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.4/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2fee6e7f41b61e98908dbaebd856673b88e78e12c041cb116a58d5e89bb11b2"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
