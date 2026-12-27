class Dots < Formula
  desc "Minimal, copy-based dotfiles manager"
  homepage "https://github.com/2h2d-co/dots"
  url "https://github.com/2h2d-co/dots/releases/download/v0.0.14/dots_0.0.14_darwin_arm64.tar.gz"
  sha256 "36806104613ae391b39f6444477b403a1428c7d91cc0b8ca38bcc6a65eb21f06"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "dots"
    man1.install Dir["docs/man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dots --version")
  end
end
