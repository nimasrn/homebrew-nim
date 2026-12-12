class Nim < Formula
  desc "An engineering team in one CLI"
  homepage "https://github.com/nimasrn/nim"
  url "https://github.com/nimasrn/nim/archive/01601466d4a286410bbf4391f8ad60f8a35f5cb3.tar.gz"
  sha256 "5669658deb9636200ef041304d7c6715ed637200ac2249c4aee07503cc973771"
  license "Apache-2.0"
  depends_on "rust" => :build

  def caveats
    <<~EOS
      This is not the Nim language compiler.
      Install this formula with:
        brew install nimasrn/nim/nim
      `brew install nim` is the Nim compiler from Homebrew core.
    EOS
  end

  def install
    cd "codex-rs" do
      system "cargo", "install", "--locked", "--path", "cli", "--bin", "nim", "--root", prefix
    end
  end

  test do
    assert_match "codex-cli", shell_output("#{bin}/nim --version")
  end
end
