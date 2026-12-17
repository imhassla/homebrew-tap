class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.16/open-agent_0.26.16_darwin_arm64.tar.gz"
      sha256 "80796cd2ed59f2f945d879312381fd6667c49711ce9bd37d37d22c76341d2fab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.16/open-agent_0.26.16_linux_amd64.tar.gz"
      sha256 "4c97d4ea3204fb41e5234fa1405e4b655967cf22647e70105c2dd82f025b1c14"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.16/open-agent_0.26.16_linux_arm64.tar.gz"
      sha256 "1f955b65e41e8228988e4f055f50f1b85ee90e2398dafc358e33b3c5982e319f"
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
