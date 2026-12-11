class Gmutils < Formula
  desc "Genmeta Binary Utilities"
  version "0.9.4"
  homepage "https://www.dhttp.net"
  license "Apache-2.0"

  on_arm do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.4-aarch64-apple-darwin.tar.gz"
    sha256 "bee7c2c939785be9f75516f611d9060fb573282a6dd904da3373f3303307e4c5"
  end

  on_intel do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.4-x86_64-apple-darwin.tar.gz"
    sha256 "5f2b67c0d901b9dedeb401ff882020e9483c1b9030ec73bf69491f14459a2424"
  end

  def install
    bin.install "genmeta", "jade"
  end

  test do
    system "#{bin}/genmeta", "version"
    system "#{bin}/jade", "--version"
  end
end
