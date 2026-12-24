class Oiu < Formula
  desc "Local MLX model server for Apple silicon Macs"
  homepage "https://github.com/RedKenrok/oiu-mlx-daemon"
  url "https://github.com/RedKenrok/oiu-mlx-daemon/releases/download/v0.1.0/oiu-0.1.0-darwin-arm64.tar.gz"
  sha256 "2318586fb2b9da84765fb244944f4f2e171621a93662636accd47db3ceef628d"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  conflicts_with "redkenrok/tap/oiu-rc", because: "both install the `oiu` program"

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
    assert_match "0.1.0", shell_output("#{bin}/oiu --version")
    assert_match "0.1.0", shell_output("#{libexec}/oiud --version")
    assert_path_exists libexec/"mlx-swift_Cmlx.bundle"
    shell_output("#{bin}/oiu --help")
  end
end
