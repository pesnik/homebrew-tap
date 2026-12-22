class Fleet < Formula
  desc "fleet command-line tool, local API server and MCP server"
  homepage "https://github.com/pesnik/fleet"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.5.0/fleet-aarch64-apple-darwin.tar.xz"
      sha256 "60fc2f9fec928a52800e2146dbb3ed638ae0468154ec8375bbd7a98925d63be9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.5.0/fleet-x86_64-apple-darwin.tar.xz"
      sha256 "7ce2fa86708a480ff8b156f90192627f3591c8a32950d427b0eba2eab1c26c17"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.5.0/fleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5c498a560c50a3fccf95c40d287a5116c85fa0732e4a81969dadc1ac1d096624"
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
