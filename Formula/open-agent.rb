class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.3/open-agent_0.26.3_darwin_arm64.tar.gz"
      sha256 "0a68e8dc443854e4729fa81a7803e616fd0a8dd01f3b180c3417603449ce1927"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.3/open-agent_0.26.3_linux_amd64.tar.gz"
      sha256 "983f9855598384dc1c3f0900d0364d613d260675be8aa2b53c4410226edc2d51"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.3/open-agent_0.26.3_linux_arm64.tar.gz"
      sha256 "14f13ef86c9e1f2ac8572d312e3b08bae275a80331465fd66c1d12c6e24a5f43"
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
