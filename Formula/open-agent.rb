class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.15/open-agent_0.26.15_darwin_arm64.tar.gz"
      sha256 "8768f16c6a4e8c02eca2ef3212deb72a9b75e4bc40ca01468873ba73aa4949f9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.15/open-agent_0.26.15_linux_amd64.tar.gz"
      sha256 "1d4e2201053a2a1a4298ecacfcec5cbf25c4eb1435946bf068e8467e31696c50"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.15/open-agent_0.26.15_linux_arm64.tar.gz"
      sha256 "8ffc50f6918cf87b3b7462af6c0a8f42e04585c88d95adc1a0167ecddf7f5dd1"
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
