class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.15.0/open-agent_0.15.0_darwin_arm64.tar.gz"
      sha256 "2aafc849516352e56c7b506d041efcd27a90cdbdc3a3e8cd40d00712b08df98e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.15.0/open-agent_0.15.0_linux_amd64.tar.gz"
      sha256 "21e515278fcb4ab38a665c76075dfd38a61741f0ffbc7e37dd5de90bf88e9097"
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
