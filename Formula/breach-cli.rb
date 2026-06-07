class BreachCli < Formula
  desc "Config-driven monorepo command runtime"
  homepage "https://github.com/radical-beard/breach"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/radical-beard/breach/releases/download/v0.1.0/breach-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a6b412869611f9153fd3c62907827eac3ecaca63b38a08f6d2aedcfa5daf75a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/radical-beard/breach/releases/download/v0.1.0/breach-cli-x86_64-apple-darwin.tar.xz"
      sha256 "795c10e499d402e8b2b28a5649c7d26ef69e5fb44322143203cc45dd2b60586f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/radical-beard/breach/releases/download/v0.1.0/breach-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b638d1245d1fa035db2062af8ad0bc00fd4d152f5b2ff62cccbdccf57b7da2a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/radical-beard/breach/releases/download/v0.1.0/breach-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7c7592355d6c24364c30cc1599ac22af4c2aeb0d951b01f28aa474623973159d"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
    bin.install "breach" if OS.mac? && Hardware::CPU.arm?
    bin.install "breach" if OS.mac? && Hardware::CPU.intel?
    bin.install "breach" if OS.linux? && Hardware::CPU.arm?
    bin.install "breach" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
