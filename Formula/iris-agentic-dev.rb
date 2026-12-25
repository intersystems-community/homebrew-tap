class IrisAgenticDev < Formula
  desc "MCP server connecting AI assistants to InterSystems IRIS — compile, test, debug ObjectScript without leaving the chat"
  homepage "https://github.com/intersystems-community/iris-agentic-dev"
  version "1.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.2/iris-agentic-dev-macos-arm64"
      sha256 "9f5a6d78a40b6fb135cb9a5d7a596b64f2902bbe59715c528b22785f2dd77153"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.2/iris-agentic-dev-macos-x86_64"
      sha256 "a6ed1cc20ebe4402846820432516072c74efa2210c74b98e92abc99a8f939162"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.2/iris-agentic-dev-linux-aarch64"
      sha256 "cda2ca6277aab421225ad5577f8a106a307086e51aad35581106221eec40be22"
    end
    on_intel do
      url "https://github.com/intersystems-community/iris-agentic-dev/releases/download/v1.8.2/iris-agentic-dev-linux-x86_64"
      sha256 "f441df5d4c743893787bf7da47641bfa9b869d09031b7f82cef0b79c0139ee8a"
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
