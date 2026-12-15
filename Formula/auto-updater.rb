class AutoUpdater < Formula
  desc "Automatically updates added package managers"
  homepage "https://github.com/mckernant1/auto-updater"
  url "https://github.com/mckernant1/auto-updater/archive/refs/tags/v0.2.8.tar.gz"
  sha256 "72185e77538e3cd0f85a1cf593c6c929d8667659249e45e82e2d303795fb5f13"

  bottle do
    root_url "https://github.com/mckernant1/auto-updater/releases/download/v0.2.8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "76deb71edfe54996a82faf86d8bd761812d805c85b2db2a648f902ebebe34983"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7d2697037c209a9f50b1cfd1d4f81b397798456586156da0a5c897a6fc90869e"
    sha256 cellar: :any,                 x86_64_linux:  "2a5aa675eea04f975507a6b7e68833598115e6be89fbbc6216c4aa18e69db560"
  end



  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
    bash_completion.install "completions/auto-updater.bash"
    zsh_completion.install "completions/_auto-updater"
  end

  def caveats; <<~EOS
    To get this to run automatically add to your zshrc or bashrc

    auto-updater upgrade

    You can also run manually with

    auto-updater upgrade [-f] [NAME]
  EOS
  end

end
