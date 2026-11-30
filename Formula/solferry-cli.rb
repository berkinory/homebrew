class SolferryCli < Formula
  desc "Send files between your devices without an account"
  homepage "https://github.com/berkinory/solferry"
  license "MIT"

  # On macOS the cask brings the command line tool along with the app.
  depends_on :linux

  on_arm do
    url "https://github.com/berkinory/solferry/releases/download/v0.0.6/solferry-cli-linux-aarch64.tar.xz"
    sha256 "e212384aac4215337b55c9aae4fb39c9aa55222ef24b2a827b09ed5d5feafe53"
  end
  on_intel do
    url "https://github.com/berkinory/solferry/releases/download/v0.0.6/solferry-cli-linux-x86_64.tar.xz"
    sha256 "25d571543e2146683ca8f91241d0e162376ac99eebaca3f689fa860900740560"
  end

  def install
    bin.install "solferry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/solferry --version")
  end
end
