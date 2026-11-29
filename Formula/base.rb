class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v0.8.0/base-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "67e054ba66cce9f07d5836a17ead52294475b990fbc32b1b40512881a175acb4"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.8.0/base-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "7fa46fdc3d835763878c6ad8d59c2f663fd64a5f31ee401919732d0ebce3d46e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.8.0/base-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "319e32d9ec9cd498429eee56beb984bec2bb74caef109c063ffc44e7e5a8dd2f"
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
