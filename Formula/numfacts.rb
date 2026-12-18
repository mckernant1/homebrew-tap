class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.5.tar.gz"
  sha256 "8843dbb23e87b026b8a7a0c76300bdbabbb5dd3c494e92568ef99dabec8b47ca"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.5.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "c7f868b5642496dfdd5a89af947900b8773bd4a67d04b229e49130c417837e08"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "213603d433d1760e04f913f8c9aa7cbdf0d9497f9a910406bf4d4402a56f8c93"
    sha256 cellar: :any,                 x86_64_linux:  "704c59087e919f38f82d21f7cde626ec697e88b31f72827bbb93621e396a75c0"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "42", shell_output("#{bin}/numfacts 42")
  end
end
