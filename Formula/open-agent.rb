class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.23.0/open-agent_0.23.0_darwin_arm64.tar.gz"
      sha256 "76b08b67126f9b4c1201c3dbbbf1feab6198a03de4e23c4a46874e65b312fbaf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.23.0/open-agent_0.23.0_linux_amd64.tar.gz"
      sha256 "7109225e394f0e5679de6e751c3e730241616ae0a38bec1b2b8c0e67864e533e"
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
