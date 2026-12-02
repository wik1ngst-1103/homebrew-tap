class PlanAtlas < Formula
  desc "Local app that aggregates Claude Code plans into one searchable, browsable place"
  homepage "https://wik1ngst-1103.github.io/plan-atlas/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.3.0/plan-atlas-aarch64-apple-darwin.tar.xz"
      sha256 "ed56d6fbea5d730e19335ec4a8132a8d3fc4c41c9bd46b93298422cf333c20db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.3.0/plan-atlas-x86_64-apple-darwin.tar.xz"
      sha256 "0da317b3dd956459df5afcff8a87d5edb339c46ae1555e64c7ffaa8295990ae5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.3.0/plan-atlas-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "34f2a45c0739d7bffe214244757947a3907f53608a2642420e3968d7ad9b2949"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.3.0/plan-atlas-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bad67c5a20e303bd3215b9fec5827d47d3b0a1869a3130d33c1d8204a8eb1837"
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
