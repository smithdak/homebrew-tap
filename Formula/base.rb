class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v0.6.0/base-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "362e64f7a65be68f2e5fe0c08debcd1135389a3acaa83c51d76e3da506435158"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.6.0/base-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f12b16b5f1182bceba9eddf62731f75f041e8544d1d567596b6583e6b7fc1c1e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v0.6.0/base-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c80d6da0dbc27e55a50adb01df0aca15d3c6067769d38c5df95f1f5eaffbff0"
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
