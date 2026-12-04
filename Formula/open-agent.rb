class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.0/open-agent_0.20.0_darwin_arm64.tar.gz"
      sha256 "d165d558150726fca6c156b5bb9ae2ba7c66a05edcc9d41fc93f6a8f9ff7d8b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.0/open-agent_0.20.0_linux_amd64.tar.gz"
      sha256 "195a400e39dfb3910514e4b50a917f7f4915cd714edd2681762e6c2cbc170b23"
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
