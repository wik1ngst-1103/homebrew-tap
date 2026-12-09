class PlanAtlas < Formula
  desc "Local app that aggregates Claude Code plans into one searchable, browsable place"
  homepage "https://wik1ngst-1103.github.io/plan-atlas/"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.6.0/plan-atlas-aarch64-apple-darwin.tar.xz"
      sha256 "ef45523911436a8008a02e7302d64efd05458879070418bc2a14deaf54b84d94"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.6.0/plan-atlas-x86_64-apple-darwin.tar.xz"
      sha256 "f2f1a6b959e604bdd8fd336ade808f28a4b9fc77c81cac164df51336f37e316d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.6.0/plan-atlas-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "127796e85ae36be4494e4c377dea265cc93538bd7ae394d19be15a0432db8a5d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.6.0/plan-atlas-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5be2fae2a15af9a59fb93aab82dca698b0a6cf5572e904393ef5e6bdb77cc326"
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
