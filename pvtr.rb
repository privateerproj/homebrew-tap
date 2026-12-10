# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.25.0/pvtr_Darwin_all.tar.gz"
    sha256 "e88b4f9fb51d36ced56b72040781f360b1c725da36821b8d0f5bf23c92f1ae05"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.25.0/pvtr_Linux_x86_64.tar.gz"
    sha256 "18056cded28d4e9dfb1e8e0e672ecde49c84578b72e678c2cdb45b1fe10e8830"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.25.0/pvtr_Linux_arm64.tar.gz"
    sha256 "1d1eec3404eb833acd580a33879faf980f79817bb82651f9bc5b9f90869d7ce5"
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
