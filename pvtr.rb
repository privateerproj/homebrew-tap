# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.26.0/pvtr_Darwin_all.tar.gz"
    sha256 "6dd58b50bb625be3f14a9770e58dfec29328a79d3a5a6fbe0c02a374a417720e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.26.0/pvtr_Linux_x86_64.tar.gz"
    sha256 "8f20f0bbbe9856455bc10a84c872f99d1e7ab579df6b156639956ea225083be6"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.26.0/pvtr_Linux_arm64.tar.gz"
    sha256 "bb311b6e562b12aa27a42ec0e10d2b3bff1ebbf5d69bd9c17e452b2493b7c648"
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
