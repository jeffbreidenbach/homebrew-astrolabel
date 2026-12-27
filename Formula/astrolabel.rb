class Astrolabel < Formula
  desc "Self-locating halftone charts: encode, decode, simulate"
  homepage "https://github.com/jeffbreidenbach/astrolabel"
  version "1.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.2/astrolabel-aarch64-apple-darwin.tar.xz"
      sha256 "90a51e7a42508725ddd29c52e74ce179e13f85053c30c981271e0cb6ff8cef18"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.2/astrolabel-x86_64-apple-darwin.tar.xz"
      sha256 "3a3091f78ab419316238d19def41186783e0bcfd42e0ef2aa9b82ada261d64b8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.2/astrolabel-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fcbde2adb0e5060796ee4121cdab60f2c972de5cd3f2a780bd63fb455bfcbbdf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.1.2/astrolabel-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "60e0dc6f4de75debecb5423dd18edf9e5fdc853726fb2a418a682166f8602fb8"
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
