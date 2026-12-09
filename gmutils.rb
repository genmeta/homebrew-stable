class Gmutils < Formula
  desc "Genmeta Binary Utilities"
  version "0.9.3"
  homepage "https://www.dhttp.net"
  license "Apache-2.0"

  on_arm do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.3-aarch64-apple-darwin.tar.gz"
    sha256 "5375c2a5818553602829cd81258a6cc34aca8c21cc773d4f51efd34a0e0b1997"
  end

  on_intel do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.3-x86_64-apple-darwin.tar.gz"
    sha256 "68fb763121aba43c7e6fa8a5a43d511c78d930e7103413a7390009105d5dba38"
  end

  def install
    bin.install "genmeta", "jade"
  end

  test do
    system "#{bin}/genmeta", "version"
    system "#{bin}/jade", "--version"
  end
end
