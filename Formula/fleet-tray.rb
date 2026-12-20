class FleetTray < Formula
  desc "fleet menu bar / tray client: shows account limits from `fleet status --json`"
  homepage "https://github.com/pesnik/fleet"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.4.0/fleet-tray-aarch64-apple-darwin.tar.xz"
      sha256 "af040e96973d96c05420ab4ab824cedfa5f9af8eb3e5a9e94c89d088c2ad639b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.4.0/fleet-tray-x86_64-apple-darwin.tar.xz"
      sha256 "e9db53f32e07ffbd192ebe417491999a07665fe1932ca3ec6ca12588428d9364"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.4.0/fleet-tray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "92cdc3c2abd0cb33e3510d1e1ea238309aa7df1d7dcd497caf862dd0af40cc25"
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
