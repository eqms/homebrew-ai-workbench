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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.5/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "bbfede68035e9264a29fd9fe1a1dc810416e37a7ed2fbabca8ab0cfaf2023b7d"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.5/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "d0ee8f2ea3e72f412ecc360cd9ce629177ebb20a1923d6b88e7adbbc99a40aad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.5/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb6c4413a02fffe7420a6b4ccdd23a23978d4902f07e98e42fb23b6569d72d3e"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.25.5/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fdcc2d466524c018d4a6f92e21a5ba4f0d13c06d27a172b35cfab95c25b9a7b"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
