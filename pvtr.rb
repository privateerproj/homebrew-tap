# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.24.3/pvtr_Darwin_all.tar.gz"
    sha256 "a906aa8086ce6572100a4de9b495d506fa1b6aba668fa4ec74cd3beedf2ca033"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.24.3/pvtr_Linux_x86_64.tar.gz"
    sha256 "79fb7831f11864293521c2dcfe92b1cd40d30ea3c13c33a5b6a3a318f4810217"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.24.3/pvtr_Linux_arm64.tar.gz"
    sha256 "570194cb9488097faee11c1b3f56e011540ad8644745ebe3a0ef913432d39902"
  end

  link_overwrite "bin/privateer"

  def install
    bin.install "pvtr"
    bin.install_symlink "pvtr" => "privateer"
  end

  test do
    system "#{bin}/pvtr", "version"
  end
end
