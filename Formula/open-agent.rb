class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.23/open-agent_0.26.23_darwin_arm64.tar.gz"
      sha256 "f61a2b15d66702ef6859e72a439b06b5ba2ed92697e45d01d44f8c0a3249220c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.23/open-agent_0.26.23_linux_amd64.tar.gz"
      sha256 "f9ce5ed7639dfcd1aca8d3a6f458089ed45ef6769f597dbea2b812afe9d136b7"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.23/open-agent_0.26.23_linux_arm64.tar.gz"
      sha256 "52c8b81cd4ba8f6bd9be48e5f97321043b7ae223e0e36ee380a7743502d2a6ae"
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
