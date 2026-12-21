# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.2/pvtr_Darwin_all.tar.gz"
    sha256 "126c4c843ef4110060017d57e21a8d41c7ed34a379ad886e7da1be4fb22d88d5"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.2/pvtr_Linux_x86_64.tar.gz"
    sha256 "ec4b920a89e0284c35c5bf671a0f979b287a9dc279bff569e3166a51bef14237"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.2/pvtr_Linux_arm64.tar.gz"
    sha256 "4b811d6d9b15273082ce9bebcd5a055dc2ac80ac2ae94faa1d03307b53ef88af"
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
