# Docs: docs/integrations/homebrew-tap.md
class Mailkite < Formula
  desc "Command-line client for MailKite email infrastructure"
  homepage "https://mailkite.dev/docs/cli"
  url "https://registry.npmjs.org/@mailkite/cli/-/cli-0.11.0.tgz"
  sha256 "3d2e386cef9983a03055bbe3aa57a09e21406cb44356ce8a6b9d8d6429b60409"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    # `mailkite --version` prints "mailkite/<VERSION> node-<node version>".
    # Upstream currently ships a stale VERSION constant ("0.1.0"), so match the
    # stable prefix; switch to `assert_match version.to_s` once that is fixed.
    assert_match "mailkite/", shell_output("#{bin}/mailkite --version")
    assert_match "MailKite command-line client", shell_output("#{bin}/mailkite --help")
  end
end
