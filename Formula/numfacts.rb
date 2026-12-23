class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.7.tar.gz"
  sha256 "4122adfebb90ad7e064eef3446028666967e80253a9fa13b153c039a705c50a5"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.7.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "a20c11554e4f07884e4ec3515657c8c6ad43be38c0644ee5146b21615b0b6bf5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c6da390426271a0d5a499f3aa8a140b0f52002a2b790b744537b31cbec5345a4"
    sha256 cellar: :any,                 x86_64_linux:  "4b99e06f09b1575bd136d03f2bb6adaaf9226283d663d907d6ab6490e1d8ff25"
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
