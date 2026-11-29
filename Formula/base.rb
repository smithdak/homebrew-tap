class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v0.9.0/base-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "9bf104e5bd53076783cb702c2ec06e4d2afeb3bd8d1d47f13977cabf490f9ea9"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.9.0/base-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "6c149706963bf68fb7e3ca7b584a2056e5f9d38415e6db2bc4e2856e242e3307"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.9.0/base-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "336fcf9f5b37362b1c5b484b624a2056e5f9d3848db00ad62f80d72c05c864ef8a1a826a0"
    end
  end

  def install
    bin.install "base"
    doc.install "README.md", "LICENSE", "CHANGELOG.md"
  end

  test do
    assert_match "base #{version}", shell_output("#{bin}/base --version")
  end
end
