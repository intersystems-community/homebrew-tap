class IrisAgenticDev < Formula
  desc "MCP server connecting AI assistants to InterSystems IRIS — compile, test, debug ObjectScript without leaving the chat"
  homepage "https://github.com/intersystems-community/iris-agentic-dev"
  version "1.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.1/iris-agentic-dev-macos-arm64"
      sha256 "4fce8cdaa9dac126302c98f6e6078a77a0f061f2cd81d80a440c6a7b77f18cb9"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.1/iris-agentic-dev-macos-x86_64"
      sha256 "dc73f802cfa5d0b98a46bed264c6fec5a5ee805612c32f6f168d494fdab0ffb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.1/iris-agentic-dev-linux-aarch64"
      sha256 "bfc8308a54a895cd203e4c483c0f83205e039480eb1ba4c1d7d3db3216edeb17"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.1/iris-agentic-dev-linux-x86_64"
      sha256 "59af1c7210b8441e043a9e1fad0f0eba52336ebadf79b34955f134af680908d8"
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
