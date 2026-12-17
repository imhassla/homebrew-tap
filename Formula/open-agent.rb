class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.2/open-agent_0.26.2_darwin_arm64.tar.gz"
      sha256 "db6080a4dcd3dc0452eb2011a080f259004c172929e82c4ed330ed57caf1b69e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.2/open-agent_0.26.2_linux_amd64.tar.gz"
      sha256 "c9e7573e54d3716cb14b7ec55dca1a294458ccbaa51a29d98eaf84f3813cf37b"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.2/open-agent_0.26.2_linux_arm64.tar.gz"
      sha256 "656194ea9b1a6e20922621a6d9f58202edcd910f10516e37820745a6dd3698bd"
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
