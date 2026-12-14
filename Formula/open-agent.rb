class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.25.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.1/open-agent_0.25.1_darwin_arm64.tar.gz"
      sha256 "095fdb5c7997c2bfd8248d57808b02031f6799ecc9adf15aad3775bb0776d054"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.1/open-agent_0.25.1_linux_amd64.tar.gz"
      sha256 "26dc1d69ff271c7d88a232ec7f5a4c5dcb217631c6c44675d3c6772d693a28c2"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.1/open-agent_0.25.1_linux_arm64.tar.gz"
      sha256 "0acf381793b9979a061a94ef0b873b7df0b2e9c51d8ae7a988f650e1d367352a"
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
