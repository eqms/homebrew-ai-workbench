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
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.1/ai-workbench-aarch64-apple-darwin.tar.gz"
      sha256 "4a1b0d463424c341109eca3e0fe3d99c77ef542c093467db82a343a2c1501b63"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.1/ai-workbench-x86_64-apple-darwin.tar.gz"
      sha256 "3696e8acbbc86ade1029926e407ddab4373ce94305dde02bfc8bb2d2393c1ea3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.1/ai-workbench-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb7cff25a0c42e23c9ef97e48230d08cd56b024610e1b30d248291d4724c0754"
    else
      url "https://github.com/eqms/ai-workbench/releases/download/v1.26.1/ai-workbench-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5317907de3e1467c071fb09b122162b7d7f4d0d3c0641fc092f7251e125c04ae"
    end
  end

  def install
    bin.install "ai-workbench"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-workbench --version")
  end
end
