class Punkt < Formula
    desc "Simple way to manage your dot(punkt)files across machine."
  homepage "https://github.com/anson-ryea/punkt"
  version "0.1.1"

  on_macos do
    # macOS on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-amd64-macos.tar.gz"
      sha256 "fa3fa70c3ba78ec31892ce97c5f95e6623550368ea5191aa44945f797f7ea225"
    end

    # macOS on Apple Silicon (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-arm64-macos.tar.gz"
      sha256 "455f96c2f0ace77a4e7ec6d6f5793c11014fc4660aef7939858d3263648873ff"
    end
  end

  on_linux do
    # Linux on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-amd64-linux.tar.gz"
      sha256 "3f2736bd32d4ec7bd45944f8fde98866265fa453685ea4a55da0ddc433fff889"
    end

    # Linux on ARM (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.1/punkt-v0.1.1-arm64-linux.tar.gz"
      sha256 "204958e88914fa738a339ded0379fcd72955b32e1b77336a7820b5876b471f36"
    end
  end

  def install
    bin.install "punkt"
  end

  test do
    system "#{bin}/punkt", "--help"
  end
end
