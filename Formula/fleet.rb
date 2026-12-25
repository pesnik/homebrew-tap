class Fleet < Formula
  desc "fleet command-line tool, local API server and MCP server"
  homepage "https://github.com/pesnik/fleet"
  version "0.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.10.0/fleet-aarch64-apple-darwin.tar.xz"
      sha256 "9003ed3dd7d14f1312ab87abcad5bdede39e484687c9922da5f18629fe4be739"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.10.0/fleet-x86_64-apple-darwin.tar.xz"
      sha256 "50a5eff2e785ade793183faffd06f87c2911f5b48468b9c527bbb811903ce90b"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.10.0/fleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8a44886bfb5e21c7a149b01b06b353c4f6cc499401d447293ac171251eb82faa"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "fleet"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fleet"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fleet"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
