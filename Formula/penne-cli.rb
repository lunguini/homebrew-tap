# Written by Penne's release workflow. Do not edit.
class PenneCli < Formula
  desc "Review-first IDE for working with coding agents, without /Applications"
  homepage "https://github.com/lunguini/penne"
  url "https://github.com/lunguini/penne/releases/download/v0.2.1/Penne-0.2.1.zip"
  sha256 "59695981f0cd45be3abdb100d10fac28db8b04202ea74734e0eaf180ef3a2315"
  license "MIT"

  depends_on :macos
  depends_on "neurosnap/tap/zmx" # terminals as sessions that outlast Penne

  def install
    # The zip holds Penne.app alone, so Homebrew unpacks into the bundle.
    (prefix/"Penne.app").install Dir["*"]
    bin.install_symlink prefix/"Penne.app/Contents/MacOS/penne"
  end

  def caveats
    <<~EOS
      Penne.app stays in Homebrew's folder, not /Applications. Start it with
        penne [folder or file]
      or as an app, which reopens the last project:
        open #{opt_prefix}/Penne.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/penne -version")
  end
end
