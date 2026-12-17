class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.4/open-agent_0.26.4_darwin_arm64.tar.gz"
      sha256 "def3defd053eaf6feda852c899f231268fe02e1d34f41c6459bbff7e7245802c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.4/open-agent_0.26.4_linux_amd64.tar.gz"
      sha256 "d07a91606eba57a4eede605e40ae0a1c93857043fec38c0c203a89b7a3a840b7"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.4/open-agent_0.26.4_linux_arm64.tar.gz"
      sha256 "60e9f38d8b0522e4cb8f654759811ea86a21e4f544eb0af0053e21f1c89810ef"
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
