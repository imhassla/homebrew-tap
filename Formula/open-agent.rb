class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.14/open-agent_0.26.14_darwin_arm64.tar.gz"
      sha256 "0c343cf14e6671d0aec251b83148e5953c135d8dbf4770b302a91d2014b80f40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.14/open-agent_0.26.14_linux_amd64.tar.gz"
      sha256 "74c6f2313625348b972b6a3ace8127d6de6ab6dc92e28f6f03068233b0ea8624"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.14/open-agent_0.26.14_linux_arm64.tar.gz"
      sha256 "49e5ac438dd04a112466eef293773e1fd84f9a591d690b8034408451fde60ab4"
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
