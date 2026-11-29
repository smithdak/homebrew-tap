class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v0.5.0/base-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c1f17c93fa60f9040d0e2891b272aff64519d6073ba3f733ec6174fab1761234"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.5.0/base-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "67e1fb23f5628e2b529e4c4a4bb884b4097fc47dbbd681066524d888f680d511"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.5.0/base-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd16e7d9d940c76f6dff83b7f68bcbe9f39abdaa68441185e9e0585116c75cb2"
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
