class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.18.0/open-agent_0.18.0_darwin_arm64.tar.gz"
      sha256 "da183120389a384d92809f3d08f993e8bd908e2d725ef1bfdca163854f814b8f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.18.0/open-agent_0.18.0_linux_amd64.tar.gz"
      sha256 "473b2c42508dea285f7366b59be0c5076ef757c4942519346a5801006a79e072"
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
