class IrisAgenticDev < Formula
  desc "MCP server connecting AI assistants to InterSystems IRIS — compile, test, debug ObjectScript without leaving the chat"
  homepage "https://github.com/intersystems-community/iris-agentic-dev"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.0/iris-agentic-dev-macos-arm64"
      sha256 "678ceda8813e81fdbff2ff52cf324e0a1b60d2b87f46829f11d1d2583cc483c5"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.0/iris-agentic-dev-macos-x86_64"
      sha256 "427d3c1d0f5b24018407c14322a0f29a0cd7e4c0dc5c73cb4d11f0a04f3677fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.0/iris-agentic-dev-linux-aarch64"
      sha256 "db0781c562fc5f53f395a32864b720c15e7c42a3d750877e3bd46d97bd9e7d34"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.0/iris-agentic-dev-linux-x86_64"
      sha256 "fc625951de7f7b23d626e1ef1ecf11f0959a7b285918143d3e546fcb202561b4"
    end
  end

  def install
    bin_name = "iris-agentic-dev-macos-arm64"
    bin_name = "iris-agentic-dev-macos-x86_64" if Hardware::CPU.intel? && OS.mac?
    bin_name = "iris-agentic-dev-linux-aarch64" if OS.linux? && Hardware::CPU.arm?
    bin_name = "iris-agentic-dev-linux-x86_64" if OS.linux? && Hardware::CPU.intel?
    bin.install bin_name => "iris-agentic-dev"
  end

  test do
    assert_match "iris-agentic-dev #{version}", shell_output("#{bin}/iris-agentic-dev --version")
  end
end
