class Punkt < Formula
    desc "Simple way to manage your dot(punkt)files across machine."
  homepage "https://github.com/anson-ryea/punkt"
  version "0.1.2"

  on_macos do
    # macOS on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.2/punkt-v0.1.2-amd64-macos.tar.gz"
      sha256 "e33097fedd19f0ba71a06552e1354251387fd3b54faa70fc4480d65d545e8af3"
    end

    # macOS on Apple Silicon (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.2/punkt-v0.1.2-arm64-macos.tar.gz"
      sha256 "4667bf06952322ebea3a17e61cb644e1c7de89f96fafce2f30dfec384c219501"
    end
  end

  on_linux do
    # Linux on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.2/punkt-v0.1.2-amd64-linux.tar.gz"
      sha256 "bde2877c410827003426a73f05b4cbbbd0c11b9752264a96f7bb41d7a7fcaa91"
    end

    # Linux on ARM (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.2/punkt-v0.1.2-arm64-linux.tar.gz"
      sha256 "a22f7b2d99b08ff4371a841f66f26bb55c0937e1c5c22f91bf1710e343356b35"
    end
  end

  def install
    bin.install "punkt"
  end

  test do
    system "#{bin}/punkt", "--help"
  end
end
