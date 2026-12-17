class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.12/open-agent_0.26.12_darwin_arm64.tar.gz"
      sha256 "22a041a2a064adeed0329aa001cebb0a9e68ded00ce2ba419639b5f3d8ac00a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.12/open-agent_0.26.12_linux_amd64.tar.gz"
      sha256 "be6d1e74eec23bcb4e5eddc618259d58f450c0b4c020c25e127160f6c48ac264"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.12/open-agent_0.26.12_linux_arm64.tar.gz"
      sha256 "e14ee9f65132ba4330405dfe716c1afc88139b000936d4a50968c1d5c241bebe"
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
