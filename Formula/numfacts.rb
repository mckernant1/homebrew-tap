class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "a4681b750b2de63105a97cd773a271deb7a8e8a5a235043f421c00bfb83aa948"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.3.tar.gz"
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
