class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.8/open-agent_0.26.8_darwin_arm64.tar.gz"
      sha256 "ceedf79b61e37e39b2b7732185a9570361248c1c1b18dae8e7a4bb08020ef300"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.8/open-agent_0.26.8_linux_amd64.tar.gz"
      sha256 "56657f4ac2d0ba2091bc857d7fb1f5720bc1a216c453cd474d151f3c072b17fb"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.8/open-agent_0.26.8_linux_arm64.tar.gz"
      sha256 "48d4d382ed8f28659e07e7d19973c78324212b753f5aeeeaa6cbc48107328763"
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
