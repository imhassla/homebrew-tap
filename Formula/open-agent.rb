class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.24/open-agent_0.26.24_darwin_arm64.tar.gz"
      sha256 "7ead1139c7634ed7edc923340b9661657b4013c83001b9b5604c91fcf0b0765d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.24/open-agent_0.26.24_linux_amd64.tar.gz"
      sha256 "827d25c853b2b1263a73098e6de7dcddc6a0cfb52c01db59de4734260a7797d3"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.24/open-agent_0.26.24_linux_arm64.tar.gz"
      sha256 "8bbfdbb549662c8fc13c08171f70812ead79da29e48beafe1d42bb09b852abae"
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
