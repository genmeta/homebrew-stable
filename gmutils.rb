class Gmutils < Formula
  desc "Genmeta Binary Utilities"
  version "0.9.2"
  homepage "https://www.dhttp.net"
  license "Apache-2.0"

  on_arm do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.2-aarch64-apple-darwin.tar.gz"
    sha256 "8f75e86045d16a06c154dd0ac815929d750bb7ee13fabbbf06777a8c53d26eff"
  end

  on_intel do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.2-x86_64-apple-darwin.tar.gz"
    sha256 "d7fac393f326a14f932020732934fb1f34135dca498e250edb6ff925a8d529dd"
  end

  def install
    bin.install "genmeta", "jade"
  end

  test do
    system "#{bin}/genmeta", "version"
    system "#{bin}/jade", "--version"
  end
end
