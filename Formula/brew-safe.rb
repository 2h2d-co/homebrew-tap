class BrewSafe < Formula
  desc "Release-age-gated Homebrew install, outdated, and upgrade commands"
  homepage "https://github.com/2h2d-co/homebrew-safe"
  url "https://github.com/2h2d-co/homebrew-safe/releases/download/v0.4.0/brew-safe_0.4.0.tar.gz"
  sha256 "de63f80e52717be197bab2c76489d1ae35e1c19de9d811e7ac77769206327429"
  license "MIT"

  def install
    libexec.install "cmd", "lib"
    # The release ships these wrappers. Homebrew reads their help from their `#:` comments.
    bin.install "bin/brew-safe-install.rb", "bin/brew-safe-outdated.rb", "bin/brew-safe-upgrade.rb"
  end

  test do
    assert_match "--dry-run", shell_output("brew safe-install --help")
    assert_match "--before", shell_output("brew safe-outdated --help")
    assert_match "--before", shell_output("brew safe-upgrade --help")
  end
end
