class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.21/open-agent_0.26.21_darwin_arm64.tar.gz"
      sha256 "8f5c49032f5576ec2371cf1f8dd6024487fc0e9b963103289cac0f528a41c062"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.21/open-agent_0.26.21_linux_amd64.tar.gz"
      sha256 "af062bd440d478019e448a0e87c9d61503e0d50098aba449fff2431f2498b995"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.21/open-agent_0.26.21_linux_arm64.tar.gz"
      sha256 "5955dc468bfea3519c2dbccbb87fdb146047ad27e765dd1bceab1a99b0422d6a"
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
