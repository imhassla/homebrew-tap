class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.24.0/open-agent_0.24.0_darwin_arm64.tar.gz"
      sha256 "483573e4d7a44680b2b6d303d7e5dc6cbb2b0a92a4749771f4fb3d58a292022e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.24.0/open-agent_0.24.0_linux_amd64.tar.gz"
      sha256 "cf6f9e3a5d1d6afcfce873452238a41a314f524a4ffcecc6beebdffa6dc73b1c"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.24.0/open-agent_0.24.0_linux_arm64.tar.gz"
      sha256 "cd0ec489251c51b16f2fb10323e81a972533f9efc2426be9974c0d1fbf28933b"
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
