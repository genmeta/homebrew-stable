class Gmutils < Formula
  desc "Genmeta Binary Utilities"
  version "0.9.5"
  homepage "https://www.dhttp.net"
  license "Apache-2.0"

  on_arm do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.5-aarch64-apple-darwin.tar.gz"
    sha256 "e146031329bf6ac640b15198df8ff6f5d7123374e53fbc41a97d85ef6724c8fe"
  end

  on_intel do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.5-x86_64-apple-darwin.tar.gz"
    sha256 "5234f1cf213f8cb9a30a9599cf30f718a510e64b2739b3b57d84c559bb5b5e22"
  end

  def install
    bin.install "genmeta", "jade"
  end

  test do
    system "#{bin}/genmeta", "version"
    system "#{bin}/jade", "--version"
  end
end
