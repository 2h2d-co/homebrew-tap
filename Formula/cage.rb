class Cage < Formula
  desc "Load 1Password Environments with age-protected service account tokens"
  homepage "https://github.com/2h2d-co/cage"
  url "https://github.com/2h2d-co/cage/releases/download/v0.0.13/cage_0.0.13_darwin_arm64.tar.gz"
  sha256 "b7ae45d2b051fc69c8de9aaaf5c6cb3503d6730d8cdb86090c4c4989a81641a0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "cage"
    man1.install "docs/man/cage.1" if (buildpath/"docs/man/cage.1").exist?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cage --version")
  end
end
