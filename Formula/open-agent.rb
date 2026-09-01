class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.13.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.13.1/open-agent_0.13.1_darwin_arm64.tar.gz"
      sha256 "98fb01e5aded3025ddd6a224920bb43939626c95722db0e4d2e20245d3a89f92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.13.1/open-agent_0.13.1_linux_amd64.tar.gz"
      sha256 "01785fe34717e338f3d6a227cd8d9bd2d3abc16bd06ef83d9a3153803d1baa80"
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
