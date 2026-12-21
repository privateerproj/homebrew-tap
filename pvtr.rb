# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.3/pvtr_Darwin_all.tar.gz"
    sha256 "f3f5231a15b17cd5e4f4e23e138fb443b90aa7eaf2508666df8a5f91983454a5"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.3/pvtr_Linux_x86_64.tar.gz"
    sha256 "488ecb722a03ccb5d81051d791a14ad59d2bfe44fd6fe61aa39c67e4ba682d07"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.3/pvtr_Linux_arm64.tar.gz"
    sha256 "acf41003e119ad467bf024e4244f2dd2d0e5f463d4081778546d9e62b26913a5"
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
