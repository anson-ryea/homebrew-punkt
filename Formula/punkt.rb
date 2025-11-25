class Punkt < Formula
    desc "Simple way to manage your dot(punkt)files across machine."
  homepage "https://github.com/anson-ryea/punkt"
  version "0.1.0"

  on_macos do
    # macOS on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.0/punkt-v0.1.0-amd64-macos.tar.gz"
      sha256 "sha256:4cb579c4aa554d4c3502ad5e2805ec8d0ce29b3748beca0e88850792691b9906"
    end

    # macOS on Apple Silicon (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.0/punkt-v0.1.0-arm64-macos.tar.gz"
      sha256 "sha256:2c38b14f109388f251c17b16631be10ba88dd61ea5344f24397f56e0db28f0ca"
    end
  end

  on_linux do
    # Linux on Intel (amd64/x86_64)
    if Hardware::CPU.intel?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.0/punkt-v0.1.0-amd64-linux.tar.gz"
      sha256 "sha256:342f5080e70b79beabf501c3d91810ae33fee0a929cb2d198ebbc28c5b1dff04"
    end

    # Linux on ARM (arm64)
    if Hardware::CPU.arm?
      url "https://github.com/anson-ryea/punkt/releases/download/v0.1.0/punkt-v0.1.0-arm64-linux.tar.gz"
      sha256 "sha256:6dc04704e13d974f9618a1f9fbed523416855c21c4c8d6c255dd92cf90743f14"
    end
  end

  def install
    bin.install "punkt"
  end

  test do
    system "#{bin}/punkt", "--help"
  end
end
