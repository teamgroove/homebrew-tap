class MitosisRs < Formula
  desc "Mitosis component compiler written in Rust"
  homepage "https://github.com/teamgroove/mitosis-rs"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c66f2da842ab410988125eb78de2c79b873a1eabb7a2411c6a463a7eebb13a29"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "24a393e4cca32561ffe8403047e2a82a11d5202434e2db65f5305b69612e1b88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "617f36c775cfdc1d84635103fe4367ac9459d1cc60ea95bb8175fdd1c75f1307"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee83e6e7156fa7d4f1d28ee6721b99e57e605379da01c0e391c93457d97b5a8a"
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
