class Lokra < Formula
  desc "Lock rows for AI agents: a policy gate between AI agents and Postgres"
  homepage "https://lokra.dev"
  version "0.8.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.6/lokra-0.8.6-macos-arm64.tar.gz"
      sha256 "99b87abb347b2e5c53027b83ecd0f5007b8b9323bb4feea5276f1929cd3dc8c1"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.6/lokra-0.8.6-macos-x86_64.tar.gz"
      sha256 "5f2e6efddfc15b48990439d2251bb705adba1eed8e986505f25607a324f81a87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.6/lokra-0.8.6-linux-arm64.tar.gz"
      sha256 "4fff6cbd22527d873b712fd159d66670d05f2ee87ec8a9b8f6715489bca29633"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.6/lokra-0.8.6-linux-x86_64.tar.gz"
      sha256 "381044f6caa1168a5816a4820e1cfb523d40be62f063ffb1f68401ac54fc9b62"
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
