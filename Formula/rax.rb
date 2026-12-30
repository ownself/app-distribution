class Rax < Formula
  desc "Minimal E2EE remote coding agent tunnel (remote brain, local hands)"
  homepage "https://github.com/ownself/rax"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ownself/rax/releases/download/v0.2.0/rax-macos-arm64.tar.gz"
      sha256 "6fc80bff67e8d7271c0dc1f6fb935d733d021b8faffd9e6cbbb3d7292df47604"
    else
      url "https://github.com/ownself/rax/releases/download/v0.2.0/rax-macos-x64.tar.gz"
      sha256 "c17bd58a5817c05abc74afc04a2d966cb1661b5afa33304d3398959039327575"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ownself/rax/releases/download/v0.2.0/rax-linux-arm64.tar.gz"
      sha256 "a9fdccad60338346fee0f5d073d987f2f1d833148e31a28ce299663717dc5a13"
    else
      url "https://github.com/ownself/rax/releases/download/v0.2.0/rax-linux-x64.tar.gz"
      sha256 "03e98251114f9261dddeab78f9eb22aa732d8d9ca198cb8f098803af92e6d6db"
    end
  end

  def install
    bin.install "rax"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    doc.install "NOTICE" if File.exist?("NOTICE")
  end

  test do
    system "#{bin}/rax", "--help"
  end
end
