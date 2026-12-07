class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.21.0/open-agent_0.21.0_darwin_arm64.tar.gz"
      sha256 "2230304ce53b71708ec3d7e9856250c1a2dcb6ac64a54cdcce659aa1f31ee501"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.21.0/open-agent_0.21.0_linux_amd64.tar.gz"
      sha256 "9253bbc221505ccb8bac622a582b1803ef580e1b534881109d1221994a1af253"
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
