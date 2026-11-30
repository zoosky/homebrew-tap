class Webdiff < Formula
  desc "The Swiss Army knife for website quality."
  homepage "https://github.com/zoosky/webdiff#readme"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zoosky/webdiff/releases/download/v0.3.0/webdiff_cli-aarch64-apple-darwin.tar.xz"
      sha256 "fd95c9c4a3b971e72e534f34980bed8eeb0a3e063a2120be9b072e445306d163"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zoosky/webdiff/releases/download/v0.3.0/webdiff_cli-x86_64-apple-darwin.tar.xz"
      sha256 "67e373d20b56c16f3678efefe632297c7a7e4361934567ba134d5e76b8c43898"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zoosky/webdiff/releases/download/v0.3.0/webdiff_cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3bde617ea11164ea08cab44928f948e288acee8972773dfe0f7b12296a33a187"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zoosky/webdiff/releases/download/v0.3.0/webdiff_cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6c4539d6828d3a47e2872f9d793a33cf458d9fe9d3e7bec1ed4df6f2df4ccaa2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
