class Astrolabel < Formula
  desc "Self-locating halftone charts: encode, decode, simulate"
  homepage "https://github.com/jeffbreidenbach/astrolabel"
  version "1.0.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.4/astrolabel-aarch64-apple-darwin.tar.xz"
      sha256 "4eabf923becd6002655c2bd80efcd6703fc4cc14e506d976718fdf7b6f435b08"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.4/astrolabel-x86_64-apple-darwin.tar.xz"
      sha256 "9c80eb6bcf07577563c7c586036306642df06e583831e063879c2290d8590cb3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.4/astrolabel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "409a6cfc0534d65d6d1a28a5cbab6e184ffe6a1c12f8f6cc1a4c77a4af40d12e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.4/astrolabel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1b56cd1f090cb10f29ec4b9be8195672b5dcb9b81b9558015f5d9d623e2ada4f"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "astrolabel"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "astrolabel"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "astrolabel"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "astrolabel"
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
