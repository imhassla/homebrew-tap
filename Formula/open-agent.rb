class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.14.0/open-agent_0.14.0_darwin_arm64.tar.gz"
      sha256 "77c827634225f45831be439694da9e007d19e3bc2a1d8daf2d13ba6cb7146be2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.14.0/open-agent_0.14.0_linux_amd64.tar.gz"
      sha256 "4092718d22ffe9e26919af00b94eabbde5ece52ed66cf1d57cb39e10142f51b9"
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
