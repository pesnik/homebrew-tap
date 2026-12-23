class FleetTray < Formula
  desc "fleet menu bar / tray client: shows account limits from `fleet status --json`"
  homepage "https://github.com/pesnik/fleet"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/pesnik/fleet/releases/download/v0.8.0/fleet-tray-aarch64-apple-darwin.tar.xz"
      sha256 "e0c928889fdabc3958281ab42a46d41466b7d7092942965c23f99ac6db0878e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.8.0/fleet-tray-x86_64-apple-darwin.tar.xz"
      sha256 "89ec9d1600f2c512b43b68a01382c273a871186c7e7ed49c167e1b45852ffd3c"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/pesnik/fleet/releases/download/v0.8.0/fleet-tray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a7babc9fac300ac21b84960189530b8e52c32f469e0a1b8f38a950c5b1174dd3"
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
