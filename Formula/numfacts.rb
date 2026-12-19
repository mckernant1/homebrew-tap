class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.5.tar.gz"
  sha256 "8843dbb23e87b026b8a7a0c76300bdbabbb5dd3c494e92568ef99dabec8b47ca"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/releases/download/v0.0.5"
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
