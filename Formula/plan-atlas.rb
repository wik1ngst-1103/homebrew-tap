class PlanAtlas < Formula
  desc "Local app that aggregates Claude Code plans into one searchable, browsable place"
  homepage "https://wik1ngst-1103.github.io/plan-atlas/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.2.0/plan-atlas-aarch64-apple-darwin.tar.xz"
      sha256 "1db92158c408f8e78f9c17a427e1b99e855de3ee53e2cde20bde6c222e664b4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.2.0/plan-atlas-x86_64-apple-darwin.tar.xz"
      sha256 "567e26b0035299bffd8b5548fa51c36d74cfef4fea3399b66530fd3ec8e62309"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.2.0/plan-atlas-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "49dfb083bc79bbbd504ac3d8a145d602916e848f618ac64839b577c13dff6a0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/wik1ngst-1103/plan-atlas/releases/download/v0.2.0/plan-atlas-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5c08fbf9571957c1111a1198652acdc69e1ccc689648e5d5170336a59400f4d8"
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
