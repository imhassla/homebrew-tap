class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.20.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.3/open-agent_0.20.3_darwin_arm64.tar.gz"
      sha256 "78390f7018b6a0cc38bb81fb9d54d91ed025dc00110267bda9b65bd65e8f833a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.20.3/open-agent_0.20.3_linux_amd64.tar.gz"
      sha256 "c4b265c1d58459a517fa7560b53aa8602e7b464deb6652ab7badd4fa91b79a5d"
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
