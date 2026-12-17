class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.19/open-agent_0.26.19_darwin_arm64.tar.gz"
      sha256 "7f32fe0f2bccc9131975ea299061d625e03366c55f1fc11979fca916194867cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.19/open-agent_0.26.19_linux_amd64.tar.gz"
      sha256 "7cc3baf993013e1d1d08d96047016b640d3063728cba7d192a2b8efdadb523f7"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.19/open-agent_0.26.19_linux_arm64.tar.gz"
      sha256 "c7ff442ae1e5b8a36476bd15693ba188281a77cf483ff6722f331c9920114fdf"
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
