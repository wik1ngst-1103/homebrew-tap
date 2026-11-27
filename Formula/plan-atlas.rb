class PlanAtlas < Formula
  desc "Local app that aggregates Claude Code plans into one searchable, browsable place"
  homepage "https://github.com/wik1ngst-1103/plan-atlas"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.1.0/plan-atlas-aarch64-apple-darwin.tar.xz"
      sha256 "60bd8e35abe48946aefc21ab7800f7aba305ac9fce24869e4ef5c7a45c22fbd5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.1.0/plan-atlas-x86_64-apple-darwin.tar.xz"
      sha256 "96215f445244cde9bf6424a0914cfaadf884489069a2dccf8ba8854734040c5a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.1.0/plan-atlas-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aa8e88cff0bf3dc26e2bd7879e843b3b8cbb3b4b48ddbcd47a8f6e3d845fd575"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.1.0/plan-atlas-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "baf906edf77089c9d032d9bd36dfb4f40e3e7e630705379ac0348055c32f5a0a"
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
