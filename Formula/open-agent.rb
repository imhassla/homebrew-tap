class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.13/open-agent_0.26.13_darwin_arm64.tar.gz"
      sha256 "3cd3d472e09c89f5e157e42fcaa9b84958fa1aadfc7f68a226115502538faaad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.13/open-agent_0.26.13_linux_amd64.tar.gz"
      sha256 "e0d95f2f88ececf8cefec8b09d2db3149eaa6ee1e4a42fae26ec8d46a9a139a5"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.13/open-agent_0.26.13_linux_arm64.tar.gz"
      sha256 "f6723e6abf9ceb63a52650283791eede9a667def8ef2ae0256cdb98a813418b8"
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
