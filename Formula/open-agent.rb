class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.20.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.2/open-agent_0.20.2_darwin_arm64.tar.gz"
      sha256 "56e0140929c1730f9ed1a6a7234d29abb3f9bd9a8077c7d16ef0d0eb52fbf340"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.2/open-agent_0.20.2_linux_amd64.tar.gz"
      sha256 "17acb3ccd6163468046407886a1915294864fcb69042a73159436bb702fbd0ab"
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
