class UioRc < Formula
  desc "Coding agent CLI with durable shell conversations"
  homepage "https://github.com/RedKenrok/uio-coding-agent"
  url "https://github.com/RedKenrok/uio-coding-agent/releases/download/v0.1.1-rc.5/uio-0.1.1-rc.5-darwin-arm64.tar.gz"
  sha256 "0c7805b898a31d447d8cd005b13ddb59b133227448e56476d837307ad196286e"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  conflicts_with "redkenrok/tap/uio", because: "both install the `uio` program"

  def install
    bin.install "uio"
    man1.install "man/uio.1"
    bash_completion.install "completions/uio.bash" => "uio"
    zsh_completion.install "completions/_uio"
    fish_completion.install "completions/uio.fish"
    doc.install "README.md", "docs"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "uio", shell_output("#{bin}/uio --version")
    ENV["UIO_DATA_DIR"] = testpath/"data"
    ENV["XDG_CONFIG_HOME"] = testpath/"config"
    ENV["UIO_SHELL_KEY"] = "homebrew-test"
    assert_match "hello", shell_output("#{bin}/uio --model fake/echo --tools=off hello")
  end
end
