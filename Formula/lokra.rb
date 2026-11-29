class Lokra < Formula
  desc "Lock rows for AI agents: a policy gate between AI agents and Postgres"
  homepage "https://lokra.dev"
  version "0.8.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.5/lokra-0.8.5-macos-arm64.tar.gz"
      sha256 "bbb6d2e6f9087563065da3647a80f4a205b82f344dfa712b98eb31e733cfd872"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.5/lokra-0.8.5-macos-x86_64.tar.gz"
      sha256 "2574507e0a7ea75786425ff4099d19884ccb41c09d14916202dfc22a517a6b8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.5/lokra-0.8.5-linux-arm64.tar.gz"
      sha256 "1766865ccfe325c1447336f75e032f900239a91fb40aff615b7609e68a22403e"
    end
    on_intel do
      url "https://github.com/lokrahq/lokra/releases/download/v0.8.5/lokra-0.8.5-linux-x86_64.tar.gz"
      sha256 "e1c2f06e20f10c3f7a3dda1de44c1b158d9dc9ad85dc504e897a9ef88b1c051f"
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
