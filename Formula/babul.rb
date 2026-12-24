# The babul command from its release: a built copy, never the source (the source stays private).
# The Babul app puts the same command in place by itself; this is for a Mac without the app.
class Babul < Formula
  desc "Gives work to your own Claude Code, each task on its own copy of the repo"
  homepage "https://babul.dev"
  url "https://github.com/babulhq/homebrew-tap/releases/download/v0.55.1/babul-0.55.1-arm64.tar.gz"
  sha256 "d9566ef60b9b3fcf939d828ae2c4230e502e1749362da72e23403d595ea215e3"

  depends_on arch: :arm64
  depends_on "gh"
  depends_on :macos

  def install
    bin.install "babul"
  end

  def caveats
    <<~EOS
      babul gives its work to Claude Code on this Mac:
        brew install --cask claude-code
    EOS
  end

  test do
    assert_match "babul", shell_output("#{bin}/babul --version")
    assert_match "Nothing found", shell_output("BABUL_HOME=#{testpath} #{bin}/babul find nothing-here")
  end
end
