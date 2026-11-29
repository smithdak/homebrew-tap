class Base < Formula
  desc "Repository operating-model core for Claude Code, Codex, GitHub Copilot, Cursor, Gemini CLI, and Antigravity"
  homepage "https://smithdak.github.io/base/"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smithdak/base/releases/download/v1.0.0/base-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "6bacc9008325780ba23c49f49b9887772e1304a84ab035d52e61860451f34072"
    end
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v1.0.0/base-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "0ab6aa0201be9aa6c39e8dc7368aa53e15dd0bb0a77d59a658162c564fe973e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/smithdak/base/releases/download/v1.0.0/base-v1.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18c86d7d4f18b9d695f05af8051196b1bd217e3a266468a2670f53788486874d"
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
