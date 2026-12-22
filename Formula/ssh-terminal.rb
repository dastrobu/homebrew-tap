class SshTerminal < Formula
  desc "MCP server that runs shell commands on a remote host over SSH"
  homepage "https://github.com/dastrobu/ssh-terminal"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.1/ssh-terminal-aarch64-apple-darwin.tar.xz"
      sha256 "e9e40b12bc33adc7275cd80251e33355b0e3a99bf8ce069180716e7197eb6bb9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.1/ssh-terminal-x86_64-apple-darwin.tar.xz"
      sha256 "b6dc74dc2f23ab088f9695c631966c4ce761ed075d98e062d33091f55f35c655"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.1/ssh-terminal-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1157f809656475e0e79da86cf5201730756332352d5e5ac26a76e0763877f877"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.1/ssh-terminal-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8713981b442c8ab58acc59393c469723cfafbd6a1b3814386e3740054203fb4c"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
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
      bin.install "ssh-terminal"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ssh-terminal"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ssh-terminal"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ssh-terminal"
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
