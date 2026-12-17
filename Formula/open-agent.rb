class OpenAgent < Formula
  desc "Cost-ladder agentic CLI over OpenRouter"
  homepage "https://github.com/imhassla/open-agent"
  version "0.26.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.1/open-agent_0.26.1_darwin_arm64.tar.gz"
      sha256 "71f19df133e4f73cea4a1a894fbdb7a15a5ea3e48db05334a255170b110773bf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.1/open-agent_0.26.1_linux_amd64.tar.gz"
      sha256 "3ab1e0dbc104ba3d536bcf38fc16a7de0bdd6251be252deb89d339f5c12cfafa"
    end
    on_arm do
      url "https://github.com/imhassla/open-agent/releases/download/v0.26.1/open-agent_0.26.1_linux_arm64.tar.gz"
      sha256 "5d011e74263b58cb300761e2d76e2898c5d74b880e2a464af829f7c7dde95a91"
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
