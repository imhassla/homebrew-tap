class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.9/open-agent_0.26.9_darwin_arm64.tar.gz"
      sha256 "149bc965f73265129ea33be3e514a49a361ef035ecebc4f0ccb266605378ecf7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.9/open-agent_0.26.9_linux_amd64.tar.gz"
      sha256 "4cd6c0fce7c98ac6575084fd11cd24c9545e901b1831019ce73d1bef4bfee170"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.9/open-agent_0.26.9_linux_arm64.tar.gz"
      sha256 "1a5f58b3bc5ea6e8cb414aac1b5ad900182d34c96683f9d8fd7c6062d86a6ae9"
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
