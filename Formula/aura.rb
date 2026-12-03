class Aura < Formula
  desc "Interactive terminal client for composing AI agents with MCP tools"
  homepage "https://github.com/mezmo/aura"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mezmo/aura/releases/download/v0.3.0/aura-darwin-arm64"
      sha256 "52d77ff58454dac75ae19dc1934b39b0a63dd15fbff32115d23a53eb5e6be190"
    end
    on_intel do
      url "https://github.com/mezmo/aura/releases/download/v0.3.0/aura-darwin-amd64"
      sha256 "941bea0036d65298939fedfd5fae884208475c7b10afb6a39e5c04eb2ec4135b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mezmo/aura/releases/download/v0.3.0/aura-linux-arm64"
      sha256 "1b44ab418b17cfe51a8047aa453a5f5b6d401f1c9feabcf84261429c60fe4f36"
    end
    on_intel do
      url "https://github.com/mezmo/aura/releases/download/v0.3.0/aura-linux-amd64"
      sha256 "b89cf78c338132d0008d811b537d0a0db57b9ae4074766d73b02e5be403e2eed"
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
