class AuraWebServer < Formula
  desc "OpenAI-compatible API server for AURA agents"
  homepage "https://github.com/mezmo/aura"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-web-server-darwin-arm64"
      sha256 "b7d30a19b37b8edadd40725318f27136e549eb542fefc76e362828a2f2b4b38a"
    end
    on_intel do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-web-server-darwin-amd64"
      sha256 "97dfb6dc16f8f65572201e47a46b1355fcf6aac161610aa494fd0a82f86683a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-web-server-linux-arm64"
      sha256 "404e917539dbdcceef7f5984d9c623fe91b47e891a1ae3da2b74e03f818af458"
    end
    on_intel do
      url "https://github.com/mezmo/aura/releases/download/v0.3.1/aura-web-server-linux-amd64"
      sha256 "36f2daec952fc5be73494fda7880bf66161f91f23b2dc5e7c35f34c26201901c"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    source = "aura-web-server-#{os}-#{arch}"

    chmod 0755, source
    bin.install source => "aura-web-server"
  end

  def caveats
    <<~EOS
      aura-web-server needs an AURA config. Point it at one with CONFIG_PATH:
        CONFIG_PATH=/path/to/config.toml aura-web-server
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aura-web-server --version")
  end
end
