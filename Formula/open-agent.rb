class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.6/open-agent_0.26.6_darwin_arm64.tar.gz"
      sha256 "693765d05d780d0d520312e74ca44a6f75648c49616e99fb6ae30baa0757f49a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.6/open-agent_0.26.6_linux_amd64.tar.gz"
      sha256 "04910d964a529b9969298d65565abc2d40876d0725543d06994b057279cb89d8"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.6/open-agent_0.26.6_linux_arm64.tar.gz"
      sha256 "c6442d4667d4db2156c1aadfc0b5eca96e523027f0cd1ee45c77ae3a115f3629"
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
