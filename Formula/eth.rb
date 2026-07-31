class Eth < Formula
  desc "Ethereum CLI: balances, prices, key generation, and transactions via Alchemy JSON-RPC"
  homepage "https://github.com/khalidjshaikh/eth.rb"
  url "https://rubygems.org/downloads/eth-rb-0.1.7.gem"
  sha256 "49d41e7787c5aded92460ab3dacfec97fe441c0dff841d4fa16cec01dff5b407"
  license "MIT"

  depends_on "ruby"

  def install
    # Install the gem and its dependencies into libexec only, so the formula
    # is self-contained and does not depend on gems already present on the
    # system. Pinning GEM_PATH prevents gem from skipping dependencies that
    # happen to be installed elsewhere.
    ENV["GEM_HOME"] = libexec.to_s
    ENV["GEM_PATH"] = libexec.to_s
    system "gem", "install", cached_download, "--no-document"

    # The gem installs its executable launcher to libexec/bin/eth.rb. Wrap it
    # in bin/ with GEM_HOME set so it resolves gems from libexec regardless of
    # the user's environment. write_env_script writes the wrapper at the
    # receiver and execs the target.
    launcher = libexec/"bin/eth.rb"
    odie "gem launcher not found: #{launcher}" unless launcher.exist?
    (bin/"eth.rb").write_env_script(launcher, GEM_HOME: ENV["GEM_HOME"])
  end

  test do
    assert_match "eth.rb v#{version}", shell_output("#{bin}/eth.rb --version")
  end
end
