class Lokra < Formula
  desc "Lock rows for AI agents: a policy gate between AI agents and Postgres"
  homepage "https://lokra.dev"
  version "0.8.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.3/lokra-0.8.3-macos-arm64.tar.gz"
      sha256 "bf417e188a558222643409e9032b3aaed7e73f457157ed68d8e94bd254cbdcfa"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.3/lokra-0.8.3-macos-x86_64.tar.gz"
      sha256 "073bf5c742603eb08b095246e1460400032000482bd29bf229d57fbb52cab298"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.3/lokra-0.8.3-linux-arm64.tar.gz"
      sha256 "04810ec8668d62ee0f425cb63fb480fa4fea020e3ddde2a02e0572b77095705f"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.3/lokra-0.8.3-linux-x86_64.tar.gz"
      sha256 "b3ec1739230cec69387ae6450521f355ff536ed276aa29279eaa86df71132dbf"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"lokra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lokra --version")
  end
end
