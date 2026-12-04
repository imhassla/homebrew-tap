class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.20.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.1/open-agent_0.20.1_darwin_arm64.tar.gz"
      sha256 "81cc5f955544804b85f99b995bcab218a02e06b21edaab31d911a0f25c6901bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.1/open-agent_0.20.1_linux_amd64.tar.gz"
      sha256 "3acdf3210f419c7907c10e15e1811b6937962a88cb59885f1479e57effd56b21"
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
