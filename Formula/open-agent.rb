class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.10/open-agent_0.26.10_darwin_arm64.tar.gz"
      sha256 "36dede9719fd0e386baa8392fc5b40f8b5b18a95a257359c1560474a9209ab4b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.10/open-agent_0.26.10_linux_amd64.tar.gz"
      sha256 "32e86511abc59990909eba6d22357e2381d5269f4470ce09eac27bcf557445da"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.10/open-agent_0.26.10_linux_arm64.tar.gz"
      sha256 "17c0a53ceca8b3bec918d5fc8bf7ef73a5d5c1f1c3ab31c373578e861af2f67c"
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
