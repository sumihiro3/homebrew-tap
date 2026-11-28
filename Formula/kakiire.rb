class Kakiire < Formula
  desc "Annotate screenshots from the command line or as an MCP server"
  homepage "https://kakiire.tep-lab.com/"
  url "https://github.com/sumihiro3/kakiire/releases/download/v0.11.1/kakiire-0.11.1-macos-arm64.zip"
  sha256 "1843879dc41e278fc0299313aba80d06b4d675f14abe4a1555d7360005299845"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "kakiire"
  end

  def caveats
    <<~EOS
      To use Kakiire as an MCP server in Claude Code:
        claude mcp add kakiire -- #{opt_bin}/kakiire mcp
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/kakiire --version").strip
  end
end
