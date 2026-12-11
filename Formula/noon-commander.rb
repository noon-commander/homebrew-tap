# Rendered by .github/workflows/release.yml into Formula/noon-commander.rb of the tap
# (ADR 0014); edit this template, never the formula in the tap.
class NoonCommander < Formula
  desc "Two-panel terminal file manager where SFTP hosts work just like the local disk"
  homepage "https://github.com/noon-commander/noon-commander"
  # Homebrew allows no `url` in `on_arm` or `on_intel` blocks.
  if Hardware::CPU.intel?
    url "https://github.com/noon-commander/noon-commander/releases/download/v0.4.0/noon-commander-0.4.0-x86_64-apple-darwin.tar.gz"
    sha256 "0545dd27edc48a94940c8a95fee3ce3327fa215de7e424a9aed3cd828d0d06ac"
  else
    url "https://github.com/noon-commander/noon-commander/releases/download/v0.4.0/noon-commander-0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "691b36b4562b19f10b1470af055f9caf7d7a904f23af5d926969074378511735"
  end
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    bin.install "noc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noc --version")
  end
end
