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
    # rusty_v8 fetches dragonbox from chromium.googlesource.com, which hangs.
    # Ask git for the same commit from GitHub instead.
    ENV["CARGO_NET_GIT_FETCH_WITH_CLI"] = "true"
    ENV["GIT_CONFIG_COUNT"] = "1"
    ENV["GIT_CONFIG_KEY_0"] = "url.https://github.com/jk-jeon/dragonbox.git.insteadOf"
    ENV["GIT_CONFIG_VALUE_0"] = "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox.git"
    cd "codex-rs" do
      system "cargo", "install", "--locked", "--path", "cli", "--bin", "nim", "--root", prefix
    end
  end

  test do
    assert_match "codex-cli", shell_output("#{bin}/nim --version")
  end
end
