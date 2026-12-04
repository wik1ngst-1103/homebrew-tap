class PlanAtlas < Formula
  desc "Local app that aggregates Claude Code plans into one searchable, browsable place"
  homepage "https://wik1ngst-1103.github.io/plan-atlas/"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.5.0/plan-atlas-aarch64-apple-darwin.tar.xz"
      sha256 "cef911cb6b1e7762dc3f1f6bf13d533c7b33d1ef89049624ef8a59f9d0d3466d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.5.0/plan-atlas-x86_64-apple-darwin.tar.xz"
      sha256 "1659dad3fe591f9caf22e08547ee54c5c37a776f4a8393615f2b241b13b1822a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.5.0/plan-atlas-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e4902690645828aa059ef89aead8f5a23e5c9c9a652b70750a3c8635eac3a395"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.5.0/plan-atlas-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "04c2137437ccb56ade12e4c9cdcd1f2d9d67612b21d1996fcb8b6f9f4bd07410"
    end
  end
  license "MIT"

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
      bin.install "plan-atlas"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "plan-atlas"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "plan-atlas"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "plan-atlas"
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
