class Gmutils < Formula
  desc "Genmeta Binary Utilities"
  version "0.9.6"
  homepage "https://www.dhttp.net"
  license "Apache-2.0"

  on_arm do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.6-aarch64-apple-darwin.tar.gz"
    sha256 "ea9ade9b3b8c97c44e3765134b6d295a9a68baafd88cad0cbde2e33f694d8b1a"
  end

  on_intel do
    url "https://download.dhttp.net/homebrew/stable/gmutils-0.9.6-x86_64-apple-darwin.tar.gz"
    sha256 "458b9ac829c5da102465dc6957216b7aef6140430ccf0d8b8d33add31aeb82df"
  end

  def install
    bin.install "genmeta", "jade"
  end

  test do
    system "#{bin}/genmeta", "version"
    system "#{bin}/jade", "--version"
  end
end
