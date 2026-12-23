class MitosisRs < Formula
  desc "Mitosis component compiler written in Rust"
  homepage "https://github.com/teamgroove/mitosis-rs"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "007492c68dc52dcf880e071a79e5b60dad1634de9cdde6ecac679edc49d134fe"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "58131031d0ec14acefc53dbd1480d881975f62d9da346b426e69e53491f09a6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e28346ffd6db286bbac0c64497beaebd798ee1a09dba8c588c143be149ce067e"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e49c55fbb5254894ac53dd723476c3a54509bf7b30bb70f1cb71a9a54faf66d"
    end
  end

  def install
    bin.install "mitosis-rs"
    bin.install "mitosis-rs-build"
  end

  test do
    assert_match "mitosis-rs", shell_output("#{bin}/mitosis-rs --help")
  end
end
