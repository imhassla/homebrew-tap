class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.13.0/open-agent_0.13.0_darwin_arm64.tar.gz"
      sha256 "f966778c32d2cd8f41e4e32c00600179d006ee6633a5dbd377a4a65bd64eab15"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.13.0/open-agent_0.13.0_linux_amd64.tar.gz"
      sha256 "dbf6db8480a3c0b055e8b3ce51ab60a7c388b8f2870d507901a8de629c258381"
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
