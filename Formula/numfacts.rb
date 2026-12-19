class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.6.tar.gz"
  sha256 "df8ec100b42934af89e5fa7a7a7557f1e8abb4c3767213b838eed2a1506e2caa"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.6.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "571a1d221ed59c6c9edf2aa3f0a5080b79ae3e769e57e198f5bfa2e659e71d1b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fd4d01ba971633440716b04ed606a8feebd9300b8cdb4954d0fd1fd2e2accb6a"
    sha256 cellar: :any,                 x86_64_linux:  "b6fd64d629de19e59caf577685da8c54a726c886de7edc63942b0561b853dc40"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
    completions_dir = Dir["target/release/build/numfacts-*/out/completions"].first
    if completions_dir
      bash_completion.install "#{completions_dir}/numfacts.bash" => "numfacts"
      zsh_completion.install "#{completions_dir}/_numfacts"
      fish_completion.install "#{completions_dir}/numfacts.fish"
    end
  end

  test do
    assert_match "42", shell_output("#{bin}/numfacts 42")
  end
end
