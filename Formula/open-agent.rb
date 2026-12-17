class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.5/open-agent_0.26.5_darwin_arm64.tar.gz"
      sha256 "8bdfacabb1da02ffba38bebd171134d8c120b7ec81606ab1e5fe9049244d4501"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.5/open-agent_0.26.5_linux_amd64.tar.gz"
      sha256 "367beda9fa03c2fca1b92474f62e1204d990e71769f694cecf885825799296f1"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.5/open-agent_0.26.5_linux_arm64.tar.gz"
      sha256 "d733dbaaefa2dea2b2c5ae1f874bb4561b3025fde9be90022e08eb3635ff5b93"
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
