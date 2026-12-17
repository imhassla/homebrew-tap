class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.11/open-agent_0.26.11_darwin_arm64.tar.gz"
      sha256 "6e4e69bccfb9331b73506fed030c2f114373782e368bf4a20b9ccf0b7d393dcf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.11/open-agent_0.26.11_linux_amd64.tar.gz"
      sha256 "c0d5a63583862226c258121ee73d608ef3b116c1321f91518d146397ca3085bd"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.11/open-agent_0.26.11_linux_arm64.tar.gz"
      sha256 "e7b27448791cac109f39d3572d7d8b9acb14d4e40acc040f30c252e0da3363db"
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
