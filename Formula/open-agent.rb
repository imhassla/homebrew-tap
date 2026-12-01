class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.16.0/open-agent_0.16.0_darwin_arm64.tar.gz"
      sha256 "51c9f918b9adaa747cc9dacf01ae80222cae5c7a10e2121438ac5e994f1e1662"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.16.0/open-agent_0.16.0_linux_amd64.tar.gz"
      sha256 "913a0dbdd80ea0d4c104e2581012fb28fb7ef5fbee08979e3bdda3cca761fbbd"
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
