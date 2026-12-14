class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.0/open-agent_0.25.0_darwin_arm64.tar.gz"
      sha256 "69556b8978982d41be60f90131444f67ec0f94edf0cc4caa1afa10d27a01e3d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.0/open-agent_0.25.0_linux_amd64.tar.gz"
      sha256 "e4f00eb9ebc91f40088b2a6f9d8dca014c20c70e414a687c9b8a605491784cd2"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.0/open-agent_0.25.0_linux_arm64.tar.gz"
      sha256 "ad46227785148d85dafaad942deea41024a1684f7925fdb5cf59fc8d1ee62075"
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
