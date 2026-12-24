# Rendered by .github/workflows/release.yml into Formula/noon-commander.rb of the tap
# (ADR 0014); edit this template, never the formula in the tap.
class NoonCommander < Formula
  desc "Two-panel terminal file manager where SFTP hosts work just like the local disk"
  homepage "https://github.com/noon-commander/noon-commander"
  # Homebrew allows no `url` in `on_arm` or `on_intel` blocks.
  if Hardware::CPU.intel?
    url "https://github.com/noon-commander/noon-commander/releases/download/v0.5.0/noon-commander-0.5.0-x86_64-apple-darwin.tar.gz"
    sha256 "cd93050ec26e4c5e8654d717192eec8fb0c7dfad1ecad26dedac1018edab404e"
  else
    url "https://github.com/noon-commander/noon-commander/releases/download/v0.5.0/noon-commander-0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "1f341d994a8f03048ed7dd66a614c43aee46071267bf4168efb6370d98565c9c"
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
