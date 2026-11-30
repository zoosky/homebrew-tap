class Webdiff < Formula
  desc "The Swiss Army knife for website quality."
  homepage "https://github.com/zoosky/webdiff#readme"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zoosky/webdiff/releases/download/v0.2.0/webdiff_cli-aarch64-apple-darwin.tar.xz"
      sha256 "b51d500973631fd9468e8e72e447b16c8d4e0c3d0d88cb0332e8126b560d5d7f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zoosky/webdiff/releases/download/v0.2.0/webdiff_cli-x86_64-apple-darwin.tar.xz"
      sha256 "c9429f184ae2742d1b2752949b21c50d19d5144d3c7c4a711123ca6a78256d46"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zoosky/webdiff/releases/download/v0.2.0/webdiff_cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9fd849250a37204e09b09618c2b13517ad4a35be1f01fe93558a9b4ab59d8811"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zoosky/webdiff/releases/download/v0.2.0/webdiff_cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "92a48e5baa246b2d7fc76518aaf9dbeb9921bea706d441623723d9df2b35e580"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "webdiff"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "webdiff"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "webdiff"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "webdiff"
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
