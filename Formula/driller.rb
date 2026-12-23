class Driller < Formula
  desc "HTTP load-testing tool with Ansible-style YAML plans"
  homepage "https://github.com/zoosky/driller"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/zoosky/driller/releases/download/0.14.4/driller-aarch64-apple-darwin.tar.gz"
      sha256 "ef7befbc48d3d0c0392f35e88da11bd24c45549bd486995b1087d1d2dfaf9880"
    end
    on_intel do
      url "https://github.com/zoosky/driller/releases/download/0.14.4/driller-x86_64-apple-darwin.tar.gz"
      sha256 "4469d30bf86313a9b784a2b3322811237b06e4603bde0622a39bc9a1bd785cde"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zoosky/driller/releases/download/0.14.4/driller-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9206708706d9a89ae5ff7bd75386d1ee8cc238949eb70fcb7d6a15af8202395b"
    end
  end

  def install
    bin.install "driller"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/driller --version")
  end
end
