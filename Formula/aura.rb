class Aura < Formula
  desc "Interactive terminal client for composing AI agents with MCP tools"
  homepage "https://github.com/mezmo/aura"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-darwin-arm64"
      sha256 "6008b4376fe1fa76a8e7da0e100cadc44af19e4348421b81931ea0e3baa9bb50"
    end
    on_intel do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-darwin-amd64"
      sha256 "c14abccea0d58046b00a0dc66580cc71c6311926558234cbf7be22fed8257029"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-linux-arm64"
      sha256 "eafa94dcd10d61668a4802fe3a93f50cda14f5d461c1769a32b39ec0d0a912b9"
    end
    on_intel do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-linux-amd64"
      sha256 "c224bc7073724894f09062128fd00e977510294d0c2a94e81366efffe04f1ba5"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    source = "aura-#{os}-#{arch}"

    chmod 0755, source
    bin.install source => "aura"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aura --version")
  end
end
