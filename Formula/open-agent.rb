class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.24.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.24.1/open-agent_0.24.1_darwin_arm64.tar.gz"
      sha256 "8cbf9c56db927d0833fe8ee75cfbfd29ad5349c71a977b49b3f20185e68e0dcb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.24.1/open-agent_0.24.1_linux_amd64.tar.gz"
      sha256 "47b43f539e93d5c444f07dced207697c4942c8446f6b2e09ee87d8e361e6256e"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.24.1/open-agent_0.24.1_linux_arm64.tar.gz"
      sha256 "45855b011b4d7b54770838d354c9dec817fea87d847592d08abff8bdd74cd747"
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
