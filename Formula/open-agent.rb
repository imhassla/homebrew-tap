class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.25.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.2/open-agent_0.25.2_darwin_arm64.tar.gz"
      sha256 "36828963f3605a5e6841ef1d5d922bc2fd682a43620341b4e5ca6db15f1fb8e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.2/open-agent_0.25.2_linux_amd64.tar.gz"
      sha256 "d6f89f6399641d6efbc9f16ac3819ce17158fdfe731a13ee2aebe80f26165702"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.25.2/open-agent_0.25.2_linux_arm64.tar.gz"
      sha256 "612a0cea6eaee113643865f4a7795b14551f39010042b35cc8be8d0b6359b98f"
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
