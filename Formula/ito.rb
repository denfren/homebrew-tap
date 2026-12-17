class Ito < Formula
  desc "A Lua script runner with a small standard library for inspecting and generating config files"
  homepage "https://github.com/denfren/ito"
  version "0.9.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/denfren/ito/releases/download/v0.9.0/ito-aarch64-apple-darwin.tar.gz"
    sha256 "9f0be81bd8a5fa904de8eb5ae2ad0df57dc0f9273269c979171ba675f634e1e2"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/denfren/ito/releases/download/v0.9.0/ito-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41feacdbfee1a6b472860a616c9e2997efa606170d79b1f83c89bdfd522aa108"
    end
    if Hardware::CPU.intel?
      url "https://github.com/denfren/ito/releases/download/v0.9.0/ito-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a87a7b734a6542d35f13d3db7ba9770f23dbb5b50fd53ac556e69d077f69d20e"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "ied", "ito"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ied", "ito"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ied", "ito"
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
