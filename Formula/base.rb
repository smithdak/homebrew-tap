class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v1.0.1/base-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "0de5090aeb4caaff99fd3c3914c98e9723cb387e3b8f5f6ca165776f475aaeea"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v1.0.1/base-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "c8e11ba368d810e6dd8694fe859c919a833d7716d04dc01bcf31c729045eb82a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v1.0.1/base-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffd0a2c477577e8407bc78120b2279739aa5f09e1deb724b826a35b207494538"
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
