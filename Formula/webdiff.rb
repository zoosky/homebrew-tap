class Webdiff < Formula
  desc "The Swiss Army knife for website quality."
  homepage "https://github.com/zoosky/webdiff#readme"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zoosky/webdiff/releases/download/v0.4.0/webdiff_cli-aarch64-apple-darwin.tar.xz"
      sha256 "a7fdffeb365e5078c994a41adc21091c99647f02bd4cd2d2143ce1fa0acde563"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zoosky/webdiff/releases/download/v0.4.0/webdiff_cli-x86_64-apple-darwin.tar.xz"
      sha256 "fbd50a5ee28da31f767daab9056c50cf8bba2ee67210bc758e2ae64df96ff1b2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zoosky/webdiff/releases/download/v0.4.0/webdiff_cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "457a1bef0642f40b00d7c331ee3eff4dac0ae36e949fc8e3f18f9b0d92cdf209"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zoosky/webdiff/releases/download/v0.4.0/webdiff_cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "836428bf494d3c09c9a905901ee78b2dd488e952874e46583265d83505405c29"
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
