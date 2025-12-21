class Punkt < Formula
    desc "Simple way to manage your dot(punkt)files across machine."
  homepage "https://github.com/anson-ryea/punkt"
  version "0.1.1"

  on_macos do
    # macOS on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-amd64-macos.tar.gz"
      sha256 "7bf2ae21513f2fedadae2cf473b34f4ab4976a1864cda8277e7363a5ada9ab80"
    end

    # macOS on Apple Silicon (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-arm64-macos.tar.gz"
      sha256 "c3f80f89c7925ff12b93d0fc58b0d561e2dde05d2ac2c6b3e9623baabbe668f1"
    end
  end

  on_linux do
    # Linux on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-amd64-linux.tar.gz"
      sha256 "798cb529d5a73e34c30d09944d68019a28d5848a71fbfb6eb677ff9cf163dbbe"
    end

    # Linux on ARM (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-arm64-linux.tar.gz"
      sha256 "cd46dc96ea30640aa41daa054ef7063b760e5b967a3d46ceff8e4cb38d8cc103"
    end
  end

  def install
    bin.install "punkt"
  end

  test do
    system "#{bin}/punkt", "--help"
  end
end
