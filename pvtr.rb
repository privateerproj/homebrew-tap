# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.24.2/pvtr_Darwin_all.tar.gz"
    sha256 "6f96906d963d704490bfd5976c1dd66d18dcdcdb7db33ebf011d082f64b78f57"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.24.2/pvtr_Linux_x86_64.tar.gz"
    sha256 "772e9dfa7efcdf068283329a04d244987782d1762a0eb96d8195d546d651d1d4"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.24.2/pvtr_Linux_arm64.tar.gz"
    sha256 "6f5d724471a684a60d68ac075094c5dab751affa0719f3e73317036ea7d7aaf5"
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
