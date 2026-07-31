# eth.rb Homebrew Tap

Homebrew tap for [eth.rb](https://github.com/khalidjshaikh/eth.rb) — an Ethereum
CLI for balances, prices, key generation, and transactions via Alchemy JSON-RPC.

## Install

```sh
brew tap khalidjshaikh/tap
brew install khalidjshaikh/tap/eth
```

The formula installs the `eth.rb` executable from the published
[eth-rb](https://rubygems.org/gems/eth-rb) gem.

## Usage

```sh
eth.rb                    # latest Ethereum block number
eth.rb <address>          # ETH balance + USD value
eth.rb --price            # current ETH/USD price
eth.rb --genkey           # generate a private key + address
eth.rb --pubkey <key>     # derive public key + address from a private key
eth.rb --send <key> <to> <amount>   # send ETH (amount in ETH or $USD)
eth.rb --version          # show version
eth.rb --help             # usage help
```

## Updating

Bump `version`, the `url`, and the `sha256` in
[`Formula/eth.rb`](Formula/eth.rb) to match a new [eth-rb release](https://rubygems.org/gems/eth-rb/versions).

```sh
shasum -a 256 eth-rb-<version>.gem
```
