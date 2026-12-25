class MitosisRs < Formula
  desc "Mitosis component compiler written in Rust"
  homepage "https://github.com/teamgroove/mitosis-rs"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "06b62a12f5c05c7afe4f09f3cdac913c463b0686a9b64feb99e85324e935413e"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "88871bac97892624215dc6d71b5e771622ab71f272a8507ea19848bcaa57ee6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3c8c5280f8b270b65914cfa84d79c17f919dc389fdd1fd370f4b427e1de9355"
    end

    on_intel do
      url "https://github.com/teamgroove/mitosis-rs/releases/download/v#{version}/mitosis-rs-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eff5da6080332afef87be503ff417c7bf707dc31a52f148599c213be9c0e1216"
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
