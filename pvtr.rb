# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.1/pvtr_Darwin_all.tar.gz"
    sha256 "878e0de263f0bcd7bc3f1855faee8f6c0cc89fd0da4416a7e776534bf61e6f8e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.1/pvtr_Linux_x86_64.tar.gz"
    sha256 "186e02090e49d5130a2ed6a97d0aa0250849821439c8ac924309fe30acf4acfb"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.1/pvtr_Linux_arm64.tar.gz"
    sha256 "76e3a7643b5ecf48d5190bf853ad23705e5d4a6a2fd54cf7d14a2cb35a1b8c32"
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
