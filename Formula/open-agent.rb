class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.17/open-agent_0.26.17_darwin_arm64.tar.gz"
      sha256 "595c4597d72d47b81fa2b2b3b7bd9be78551e738bdf2728e1b506f0aae2bd2a0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.17/open-agent_0.26.17_linux_amd64.tar.gz"
      sha256 "9a6a075623d884d8df209de762b67eefc3a681915c58cea886b997be5a98b1d7"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.17/open-agent_0.26.17_linux_arm64.tar.gz"
      sha256 "75fabb3c01222495a5155297a56a96fec801399eba7af0b0d70a572086555e99"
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
