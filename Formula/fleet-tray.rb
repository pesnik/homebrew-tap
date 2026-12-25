class FleetTray < Formula
  desc "fleet menu bar / tray client: shows account limits from `fleet status --json`"
  homepage "https://github.com/pesnik/fleet"
  version "0.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.10.0/fleet-tray-aarch64-apple-darwin.tar.xz"
      sha256 "88ef0997e14e92b4d4f069adc9689ac5df68e2b161d99616af6fe8cd3884e5ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.10.0/fleet-tray-x86_64-apple-darwin.tar.xz"
      sha256 "7f0ce7fd689815762f335f264b1b37b1287983429ecf97221534ce7246b6d5df"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.10.0/fleet-tray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4ac8acaea9327b0c1435287812af3d4ac60af92db20bf8ecb1f27ad5d698000e"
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
      bin.install "fleet-tray"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "fleet-tray"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "fleet-tray"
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
