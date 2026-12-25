class Fleet < Formula
  desc "fleet command-line tool, local API server and MCP server"
  homepage "https://github.com/pesnik/fleet"
  version "0.11.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.11.0/fleet-aarch64-apple-darwin.tar.xz"
      sha256 "d554d6cdaf87198f46157bd1ffcedec1c905059fac3782cc9f8925955cffb140"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.11.0/fleet-x86_64-apple-darwin.tar.xz"
      sha256 "b020e1afce38b44694c482ea6600e2c082ed7f7fd7c1c871daeb73d75a3945e7"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.11.0/fleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a7403df467031e0a7bd764d4c45af9c8694eeeed5417c0b3c83ddfe3ef9000d6"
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
