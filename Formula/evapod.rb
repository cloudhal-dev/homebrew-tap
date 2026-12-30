# Made by release/formula.sh in https://github.com/cloudhal-dev/evapod. Do not change it by hand.
class Evapod < Formula
  desc "Puts your own web server on a public host name without opening a port"
  homepage "https://github.com/cloudhal-dev/evapod"
  version "0.0.1"
  license "Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/cloudhal-dev/evapod/releases/download/v0.0.1/evapod-0.0.1-aarch64-apple-darwin.tar.gz"
    sha256 "c9180732d74bd591dcd0983f3a46c8ea7753bcfd9e0dbcb93347d97efd6117ea"
  else
    url "https://github.com/cloudhal-dev/evapod/releases/download/v0.0.1/evapod-0.0.1-x86_64-apple-darwin.tar.gz"
    sha256 "484d6f07d51ab8bcb5a27c3db5cfb096ef20c1bae3fd2e5ad0ffed22f82d98d7"
  end

  depends_on :macos

  def install
    bin.install "evapod"
    pkgshare.install "service"
    prefix.install "THIRD-PARTY-LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/evapod --version")
    system bin/"evapod", "keygen", testpath/"agent.key"
    assert_path_exists testpath/"agent.key"
  end
end
