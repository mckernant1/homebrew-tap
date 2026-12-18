class AutoUpdater < Formula
  desc "Automatically updates added package managers"
  homepage "https://github.com/mckernant1/auto-updater"
  url "https://github.com/mckernant1/auto-updater/archive/refs/tags/v0.2.9.tar.gz"
  sha256 "8591c4110a3d3d6adc92829915ca7ef5856c0ee17035e1005b4b778874d474b9"

  bottle do
    root_url "https://github.com/mckernant1/auto-updater/archive/refs/tags/v0.2.9.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "76deb71edfe54996a82faf86d8bd761812d805c85b2db2a648f902ebebe34983"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7d2697037c209a9f50b1cfd1d4f81b397798456586156da0a5c897a6fc90869e"
    sha256 cellar: :any,                 x86_64_linux:  "2a5aa675eea04f975507a6b7e68833598115e6be89fbbc6216c4aa18e69db560"
  end



  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
    completions_dir = Dir["target/release/build/auto-updater-*/out/completions"].first
    if completions_dir
      bash_completion.install "#{completions_dir}/auto-updater.bash" => "auto-updater"
      zsh_completion.install "#{completions_dir}/_auto-updater"
      fish_completion.install "#{completions_dir}/auto-updater.fish"
    end
  end

  def caveats; <<~EOS
    To get this to run automatically add to your zshrc or bashrc

    auto-updater upgrade

    You can also run manually with

    auto-updater upgrade [-f] [NAME]
  EOS
  end

end
