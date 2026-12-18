class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.20/open-agent_0.26.20_darwin_arm64.tar.gz"
      sha256 "bf331ff6fc465675fcaeb54b26b9d1fbecba4ad208087f4df986e4ab0d03b5a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.20/open-agent_0.26.20_linux_amd64.tar.gz"
      sha256 "39c644e1ef95f3a42dd84597344eb9c6127b86dd2cb9b01ee2ac604d6eb963d3"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.20/open-agent_0.26.20_linux_arm64.tar.gz"
      sha256 "4b0cb6459aa1fe742d1cc53033cd0b78b9bbb31f8fae0f51dc4a11e83082fdc4"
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
