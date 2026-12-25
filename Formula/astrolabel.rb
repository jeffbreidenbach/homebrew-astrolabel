class Astrolabel < Formula
  desc "Self-locating halftone charts: encode, decode, simulate"
  homepage "https://github.com/jeffbreidenbach/astrolabel"
  version "1.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.0/astrolabel-aarch64-apple-darwin.tar.xz"
      sha256 "c6e3047c347651f4a0eba7b86cdf85fd6e82f083294fffb2b4c979eb7fcd6138"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.0/astrolabel-x86_64-apple-darwin.tar.xz"
      sha256 "8839692ee8da5bc9300c1b31b3d925575d07af91d9a5ef84474c18a7b9e7c747"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.0/astrolabel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7da79f2577c22bed0705da9ef3cc6aeccb38d09c70aa690a189901f35e59129f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.0/astrolabel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3dfbff144b7ad5f6f1f5fbaf12486dd354072c5f9cb67ab75b88df42a7abb3dd"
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
