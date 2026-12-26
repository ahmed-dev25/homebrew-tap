# Homebrew formula template. The release script fills in the sha256 values from SHA256SUMS.txt.
# Publish in a tap repository (e.g. bloodmcp/homebrew-tap) as Formula/bloodmcp.rb.
class Bloodmcp < Formula
  desc "The six official MCP reference servers in one tiny native binary"
  homepage "https://github.com/ahmed-dev25/bloodmcp"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ahmed-dev25/bloodmcp/releases/download/v#{version}/bloodmcp-macos-arm64.tar.gz"
      sha256 "f924ef588686e5fec387c847b19c0c74c3881742d8aefe288c8015446e39a466"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ahmed-dev25/bloodmcp/releases/download/v#{version}/bloodmcp-linux-x86_64.tar.gz"
      sha256 "3ab63b62329a701d9a2e1ab61aeeb81f236cb904cf0be2ee211a8718e18e70c6"
    end
    on_arm do
      url "https://github.com/ahmed-dev25/bloodmcp/releases/download/v#{version}/bloodmcp-linux-arm64.tar.gz"
      sha256 "daff6bc1922697571c951be4c6f2e1c8b26035d7d9194cf5ec2dabe3f0162431"
    end
  end

  def install
    bin.install "bloodmcp", "bloodmcp-fetch"
    doc.install "LICENSE", "NOTICE", "README.md"
  end

  test do
    assert_match "usage:", shell_output("#{bin}/bloodmcp 2>&1", 1)
  end
end
