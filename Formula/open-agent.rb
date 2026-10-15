class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.15.1/open-agent_0.15.1_darwin_arm64.tar.gz"
      sha256 "49b17c115bce071f7de8a4fa8fbbdf16348868352b3a804ac4bf3a22627e262c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.15.1/open-agent_0.15.1_linux_amd64.tar.gz"
      sha256 "94c862e135a69616c36ea501bf3375643a0a4f5786c2ddad5cbec350856bab3b"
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
