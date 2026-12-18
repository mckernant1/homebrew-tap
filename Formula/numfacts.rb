class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "08d1236d6cb0f73d2f9201c3b1de5075ce3b7612bd83e211caf1cc426d1b21e6"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/releases/download/v0.0.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "345d622b93ac6fff3ee8f362b5cb70688400308cd2dc4e27a32ef3ea761de480"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0a83a4f141ce996a385883ae8f6509b26f4bf4dffefdfadc3ec67812a0d0f070"
    sha256 cellar: :any,                 x86_64_linux:  "8dd2baa4dc82d6d1b58a6247f37143c501a7d28b89c83d5b39f66d01797a6e31"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "42", shell_output("#{bin}/numfacts 42")
  end
end
