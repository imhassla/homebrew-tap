class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.22.0/open-agent_0.22.0_darwin_arm64.tar.gz"
      sha256 "4503fa444fd6154576150cfd37f0ffa3275668456887644d94831e86ed5eb1a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.22.0/open-agent_0.22.0_linux_amd64.tar.gz"
      sha256 "4aeb55bbae036d38c3e0c7acc55175f89d893adbc6b5d840940a36454796db51"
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
