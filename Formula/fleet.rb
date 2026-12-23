class Fleet < Formula
  desc "fleet command-line tool, local API server and MCP server"
  homepage "https://github.com/pesnik/fleet"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.8.0/fleet-aarch64-apple-darwin.tar.xz"
      sha256 "368afb9d60e84d89d7d81255981d461c6059c5cbf2e4f2a562b79e4306eade5c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.8.0/fleet-x86_64-apple-darwin.tar.xz"
      sha256 "c6b22f634095a57232f0553e5cc6d5dded613818471390da5289a8f985c7d3e8"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.8.0/fleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5759dd4575a166de7b6b6a5f0d56c938dc3b19deb682f01a85a8d55654a34da4"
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
