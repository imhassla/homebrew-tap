class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.0/open-agent_0.26.0_darwin_arm64.tar.gz"
      sha256 "b08472eba5a136dd94ff1b5b528257f02336fd4db577d3206029068cc7033348"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.0/open-agent_0.26.0_linux_amd64.tar.gz"
      sha256 "df75797f5288b77355e52546fc252bb685b7d2464101c06608da88cfd6e73c22"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.0/open-agent_0.26.0_linux_arm64.tar.gz"
      sha256 "1d6d702c5fbe98b514ea1e85f7f8b47ebb008fb473f6bc3a489ad78a72679d8d"
    end
  end

  def install
    bin.install "open-agent"
  end

  def caveats
    <<~CAVEATS
      Set an OpenRouter API key (first match wins):
        export OPENROUTER_KEY=sk-or-...
        or put it in ~/.config/open-agent/.env
    CAVEATS
  end

  test do
    assert_match "open-agent", shell_output("#{bin}/open-agent version")
  end
end
