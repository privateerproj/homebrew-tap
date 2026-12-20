# typed: false
# frozen_string_literal: true

class Pvtr < Formula
  desc "Pluggable compliance testing framework"
  homepage "https://github.com/privateerproj/pvtr"
  license "Apache-2.0"

  if OS.mac?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.0/pvtr_Darwin_all.tar.gz"
    sha256 "a1fcfaafd345a60c0f137d00903ebdbe3ca15ed5b4254261ca5a8ad8c1b2d193"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.0/pvtr_Linux_x86_64.tar.gz"
    sha256 "dd4c163a43fc1083e5dd3774946538e925d6dafd974e98d0538848be53bb4e46"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/privateerproj/pvtr/releases/download/v0.27.0/pvtr_Linux_arm64.tar.gz"
    sha256 "547cad4ed126fb5abcd4fdc64b8067eda5c5e9418f5efdba3f4dc4a83d5f0b18"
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
