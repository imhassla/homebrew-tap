class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.18/open-agent_0.26.18_darwin_arm64.tar.gz"
      sha256 "0dd2f8a1eb39c93cb7a055b58ab92b3210eda6dd3bbba82542c7d69609638e68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.18/open-agent_0.26.18_linux_amd64.tar.gz"
      sha256 "36d0b6b541a0109d9284228dad6346e6f07840527fc8a571edd1c03dd5db2225"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.18/open-agent_0.26.18_linux_arm64.tar.gz"
      sha256 "38eff0119ed5d7c2b8f6a13c080a91ce468040e89c5414487bae3ae314391ee9"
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
