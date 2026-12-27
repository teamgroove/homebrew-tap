class MitosisRs < Formula
  desc "Mitosis component compiler written in Rust"
  homepage "https://github.com/teamgroove/mitosis-rs"
  version "0.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "18a770dc1b621a24381fd08a92df2e740386ea43e56edfab5a43ac5aaee3e91c"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "619e99374a4596e057880f29ed138b92f57cd1b245f01388f400ca7cafa33a18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae10ff96c80a7c689a509c903fd560bcdcd89636f512b2a9f16b9806ee06ceb7"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61558a7b137099f383e8dc8ac0e3237f87498c515efbd658bbc8b19716ae19b5"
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
