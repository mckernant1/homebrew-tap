class AutoUpdater < Formula
  desc "Automatically updates added package managers"
  homepage "https://github.com/mckernant1/auto-updater"
  url "https://github.com/mckernant1/auto-updater/archive/refs/tags/v0.2.9.tar.gz"
  sha256 "8591c4110a3d3d6adc92829915ca7ef5856c0ee17035e1005b4b778874d474b9"

  bottle do
    root_url "https://github.com/mckernant1/auto-updater/releases/download/v0.2.9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e84387d9f8e74898754143e3e3ee00df17d3ef31242677601847b65a1e3a0a8a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9d802969725596bed55cf8c3145132a1e95bee65107d5e5872df9d8affce7036"
    sha256 cellar: :any,                 x86_64_linux:  "99ae81c0a9d6451fc8ef6efcdfbbb3f5ab7f5795f105f1c8e51006c36cced95d"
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
