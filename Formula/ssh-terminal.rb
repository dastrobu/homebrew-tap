class SshTerminal < Formula
  desc "MCP server that runs shell commands on a remote host over SSH"
  homepage "https://github.com/dastrobu/ssh-terminal"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.0/ssh-terminal-aarch64-apple-darwin.tar.xz"
      sha256 "e8832d1fafa9cd4aeabd9a8b4688c48c9c865c18200ea87e2a12d2ab59a92d28"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.0/ssh-terminal-x86_64-apple-darwin.tar.xz"
      sha256 "fd3679fbd38826c0c037bbf78cb8b4856e22b6d4fe5d8772bf58230196610381"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.0/ssh-terminal-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fdef0dcd4ce09d6bda6f75693ac18b2364cce57cfd7e0e57fe8e2a4041ab0d5e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dastrobu/ssh-terminal/releases/download/v0.1.0/ssh-terminal-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "32e857279a82c22033c84f9c97dfc16381c50066f0ee6b46ec2b15da23228937"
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
