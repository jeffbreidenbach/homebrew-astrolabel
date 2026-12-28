class Astrolabel < Formula
  desc "Self-locating halftone charts: encode, decode, measure"
  homepage "https://github.com/jeffbreidenbach/astrolabel"
  version "1.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.0/astrolabel-aarch64-apple-darwin.tar.xz"
      sha256 "275551c05a4b577471f8425160783e9ce039211868db10b23e3e2caae6189e9e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.0/astrolabel-x86_64-apple-darwin.tar.xz"
      sha256 "e8bbb6db6df7e70757825cd43ca5c28363e45aff94450c721359d4b529a85373"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.0/astrolabel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c269407e66f7428897d81ac4add8b8f5d30dac30b76d352b9bb65b1eb43d70a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.0/astrolabel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fe3453befeead04536b2b4b693384d5f65583ed8279cf640d9eab0691aac58b7"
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
