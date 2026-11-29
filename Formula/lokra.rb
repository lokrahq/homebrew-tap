class Lokra < Formula
  desc "Lock rows for AI agents: a policy gate between AI agents and Postgres"
  homepage "https://lokra.dev"
  version "0.8.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.4/lokra-0.8.4-macos-arm64.tar.gz"
      sha256 "82628b6ad8ee61ba6ed9fe7e8b701bad94675d604becaafed3e3225c325a7478"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.4/lokra-0.8.4-macos-x86_64.tar.gz"
      sha256 "d7385a7f1fe764b0d8dab1495a3b52d62455c59c306661f4c6084187621da345"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.4/lokra-0.8.4-linux-arm64.tar.gz"
      sha256 "0cdf27ec170f81a879b36db4bdddcf42c6ec8fcc2f9d446db10b4a2fc1cea20a"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.4/lokra-0.8.4-linux-x86_64.tar.gz"
      sha256 "27c71339eef4872209d3b9b07ecda61bbc2ca0b151b53722ed41d0415aca5881"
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
