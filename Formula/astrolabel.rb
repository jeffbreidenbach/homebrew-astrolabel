class Astrolabel < Formula
  desc "Self-locating halftone charts: encode, decode, measure"
  homepage "https://github.com/jeffbreidenbach/astrolabel"
  version "1.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.1/astrolabel-aarch64-apple-darwin.tar.xz"
      sha256 "c25fcdbdb8f753c9daad8e26d1e17cc776fd37407db4c32af2ba01a765c0ce36"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.1/astrolabel-x86_64-apple-darwin.tar.xz"
      sha256 "1c39c94d1e642beac695a554cf1f0fa7520d7f37d538d529c76db7f81916db82"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.1/astrolabel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5af5b0451fe8bf4f593595cf78766e14855c8a7c8dec0393fa01dd7b7c99483"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.2.1/astrolabel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ecb49ee9f08843f18008627ea1d6ec674d76eb373e43cbfffe4979e173d6456"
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
