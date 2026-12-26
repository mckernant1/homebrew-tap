class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.8.tar.gz"
  sha256 "4f2060e7ec64fd19b7fbc431183fcc0c73e598fb3d0138cdf31efed3aa6d13a7"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.8.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "1241f871bc1e4fb05750f72e49fc17e9b9b934c3f54a8bcafeee55ad1648f3bb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a6bde93eb52ecf8779e371ee48bd022132607423dd52f856aa9455c3bb94be7f"
    sha256 cellar: :any,                 x86_64_linux:  "f03cc6d71db8aa48c9e2f88925242b1a9ee5d2a12b146358248b8122d527d81f"
  end

  depends_on "rust" => :build

  def install
    ENV["CARGO_TARGET_DIR"] = buildpath/"target"
    system "cargo", "install", *std_cargo_args

    completions_dir = Dir["#{buildpath}/target/release/build/numfacts/**/out/completions"].first
    odie "Could not find generated completions directory" unless completions_dir

    bash_completion.install "#{completions_dir}/numfacts.bash" => "numfacts"
    zsh_completion.install "#{completions_dir}/_numfacts"
    fish_completion.install "#{completions_dir}/numfacts.fish"
  end

  test do
    assert_match "42", shell_output("#{bin}/numfacts 42")
  end
end
