class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, and Cursor"
  homepage "https://smithdak.github.io/base/"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v0.4.0/base-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "234ff81abead1bfe6537c453aca2d8b18d25b7c8b8e03f2ae71e25841f7e09ad"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.4.0/base-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "f4bd80d0166bbe67bafc858097e75d37139714196733ac11c1d286cf7742e46d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.4.0/base-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9002d35e3eed780abcde9642e26550746411f0dd9700deaab0f68a1f770b5702"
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
