class EthRb < Formula
  desc "Ethereum CLI: balances, prices, key generation, and transactions via Alchemy JSON-RPC"
  homepage "https://github.com/khalidjshaikh/eth.rb"
  url "https://rubygems.org/downloads/eth-rb-0.1.7.gem"
  sha256 "49d41e7787c5aded92460ab3dacfec97fe441c0dff841d4fa16cec01dff5b407"
  license "MIT"

  depends_on "ruby"

  def install
    ENV["GEM_HOME"] = libexec.to_s
    system "gem", "install", cached_download, "--no-document"
    (libexec/"bin").env_script_all_files(bin, GEM_HOME: ENV["GEM_HOME"])
  end

  test do
    assert_match "eth.rb v#{version}", shell_output("#{bin}/eth.rb --version")
  end
end
