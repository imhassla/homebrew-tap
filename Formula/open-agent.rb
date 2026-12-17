class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.7/open-agent_0.26.7_darwin_arm64.tar.gz"
      sha256 "246410617f403a7e54db211acd8aa63c23d71b372e5e54d13390d093b5346032"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.7/open-agent_0.26.7_linux_amd64.tar.gz"
      sha256 "7e4bd338e1ed617a32e21452a56b6809c9e1ca6dfecfadd0245372d8bdb3a21a"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.7/open-agent_0.26.7_linux_arm64.tar.gz"
      sha256 "9e41ab3592863420c5db382328c96fbb0fc1defc338446682b5f9e105a7f99ac"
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
