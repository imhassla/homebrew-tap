class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.22/open-agent_0.26.22_darwin_arm64.tar.gz"
      sha256 "cb9b7f73a2a4a0769bf091da115cafa25949343807d9779dd2873bd7f6270a44"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.22/open-agent_0.26.22_linux_amd64.tar.gz"
      sha256 "d1ea3210793c35800c0782e15d090e315cc4e574b69be15ecf1789bca2692d60"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.22/open-agent_0.26.22_linux_arm64.tar.gz"
      sha256 "f18eeabb5ab524ace90ca65b4538f9bf8b7a91a7a6a096da7668621e035388eb"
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
