class Astrolabel < Formula
  desc "Self-locating halftone charts: encode, decode, simulate"
  homepage "https://github.com/jeffbreidenbach/astrolabel"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.0/astrolabel-cli-aarch64-apple-darwin.tar.xz"
      sha256 "79e8895dc491594d292276d25a6092036bafa092f3a09d70d05d7f161095b5e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.0/astrolabel-cli-x86_64-apple-darwin.tar.xz"
      sha256 "60d6e4abab25f68d6b1c00480f514381b9ea14e2dd73139ed332639abd4be5c3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.0/astrolabel-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5cf8f466e8dab77af7153e64bf85a345ec94677f0b5332d9c8a9d0985aee1159"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jeffbreidenbach/astrolabel/releases/download/v1.0.0/astrolabel-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "de72e6ca62d466b6cb2f81067a1ee9b8f22166441f86125a352f5c82a86cfcb0"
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
