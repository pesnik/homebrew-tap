class FleetTray < Formula
  desc "fleet menu bar / tray client: shows account limits from `fleet status --json`"
  homepage "https://github.com/pesnik/fleet"
  version "0.9.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.9.0/fleet-tray-aarch64-apple-darwin.tar.xz"
      sha256 "edfdbd04e39023859c913b2773a7e01746c261e059798eadedac80791707be47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.9.0/fleet-tray-x86_64-apple-darwin.tar.xz"
      sha256 "a65ce57c962a026636cdca89927e9654d52ef250676f26cc66f57600aff65ba4"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.9.0/fleet-tray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "69244e9184817164abe693bcf1ef58ade3f758616e796ec59a3a8cd08be07123"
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
