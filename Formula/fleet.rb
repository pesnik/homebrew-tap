class Fleet < Formula
  desc "fleet command-line tool, local API server and MCP server"
  homepage "https://github.com/pesnik/fleet"
  version "0.9.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.9.1/fleet-aarch64-apple-darwin.tar.xz"
      sha256 "b23b1656a19e2da0bc5d4a0284e9064597cc9576d2f0b3f77524090c4f47bfcb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.9.1/fleet-x86_64-apple-darwin.tar.xz"
      sha256 "ce93032b68cf1dfe97527f61f8c23aef400214e9b8f16224d6a76cf47384676c"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.9.1/fleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5e634ecf5ac4a93f92362146824995e32031702648aba9c385b1f5fff54ddd15"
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
