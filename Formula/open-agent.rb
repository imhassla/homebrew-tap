class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.19.0/open-agent_0.19.0_darwin_arm64.tar.gz"
      sha256 "a3ba929e4470690fa12a32046594529fff1061314d21e5ee6912b969951182d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.19.0/open-agent_0.19.0_linux_amd64.tar.gz"
      sha256 "6e782e6682a6823e9087e46a65d9ae81e4d1238e5706598ddbc0b2d9bbf31b82"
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
