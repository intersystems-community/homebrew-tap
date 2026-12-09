class IrisAgenticDev < Formula
  desc "MCP server connecting AI assistants to InterSystems IRIS — compile, test, debug ObjectScript without leaving the chat"
  homepage "https://github.com/intersystems-community/iris-agentic-dev"
  version "1.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.7.2/iris-agentic-dev-macos-arm64"
      sha256 "cf0a26e2abc76af7ac20401f82ec8e6873849885898599278140b924c7a2bba6"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.7.2/iris-agentic-dev-macos-x86_64"
      sha256 "28ac77108bf9e93e4b247f6ed2f9b01500bd2892e9927b1706eddf32c723e038"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.7.2/iris-agentic-dev-linux-aarch64"
      sha256 "ca838d4241bc1a2f982e8a68fb73fddead96dee7255d3dd97713b74d43f1cae1"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.7.2/iris-agentic-dev-linux-x86_64"
      sha256 "979fcebd6a5501c6666a0dea52e974d6f2bab455d6400b13f9495e7964e463eb"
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
