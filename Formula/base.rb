class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v0.7.0/base-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "50230dc276cab4a7fa21e52d49317bbc6cbe8e3369cdccbbdeac8416e3f121cf"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.7.0/base-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9804ab2062c7767228d33e7df6e1558e21eaa28ef9c44f55d251788313346ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.7.0/base-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f90463b5fefb38ff8e591ec65192bc258f7eeaf6d36cdcba1b99c3ecbfd792a"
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
