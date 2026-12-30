class OiuRc < Formula
  desc "Local MLX model server for Apple silicon Macs"
  homepage "https://github.com/RedKenrok/oiu-mlx-daemon"
  url "https://github.com/RedKenrok/oiu-mlx-daemon/releases/download/v0.2.0-rc.1/oiu-0.2.0-rc.1-darwin-arm64.tar.gz"
  sha256 "668f1db6f36f58dae1eb82caaecd795564ec8867cf4061bf7654896574503e9c"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  conflicts_with "redkenrok/tap/oiu", because: "both install the `oiu` program"

  def install
    libexec.install "oiu", "oiud", *Dir["*.bundle"]
    bin.write_exec_script libexec/"oiu"
    bash_completion.install "completions/oiu.bash" => "oiu"
    zsh_completion.install "completions/_oiu"
    man1.install "man/oiu.1"
    doc.install "README.md", "docs"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  def caveats
    <<~EOS
      If you installed the on-demand LaunchAgent with `oiu install`, run
      `oiu install` again after upgrading so launchd runs the new binary.
    EOS
  end

  test do
    assert_match "0.2.0-rc.1", shell_output("#{bin}/oiu --version")
    assert_match "0.2.0-rc.1", shell_output("#{libexec}/oiud --version")
    assert_path_exists libexec/"mlx-swift_Cmlx.bundle"
    shell_output("#{bin}/oiu --help")
  end
end
