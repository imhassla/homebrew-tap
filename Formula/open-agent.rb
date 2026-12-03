class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.17.0/open-agent_0.17.0_darwin_arm64.tar.gz"
      sha256 "a86396a8caf2094f882fff18d638865e33337746349972fd7fccb95cf370b05a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.17.0/open-agent_0.17.0_linux_amd64.tar.gz"
      sha256 "c1a4b70a7eeaa68bae3e42baa49ddb6e2dabd3aac7c9ea0eed0b91f57d1d9609"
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
