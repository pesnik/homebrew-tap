class FleetTray < Formula
  desc "fleet menu bar / tray client: shows account limits from `fleet status --json`"
  homepage "https://github.com/pesnik/fleet"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.3.0/fleet-tray-aarch64-apple-darwin.tar.xz"
      sha256 "685b49d96c4e225bbcca5d8f40ff5374ec112e8bc3cc07ea90632ab5de57b34b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.3.0/fleet-tray-x86_64-apple-darwin.tar.xz"
      sha256 "8890fab5f4dbafbcf77d91e3b331d867a429a8904bb239b82dd42d160c3a41e1"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.3.0/fleet-tray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "33bfbeb1100643598a12a1ee6fd1ed6d6a6212c1aa8eb30f3e7d0a782a61cc5d"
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
