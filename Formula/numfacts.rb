class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "08d1236d6cb0f73d2f9201c3b1de5075ce3b7612bd83e211caf1cc426d1b21e6"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.2.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "41ae00e7b6dc139af4c4b582cd32215b8a5b5d77c4e3c45dfaf46d8f76f6d5fd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e0b61d4da3a1de3b00a11f82669a73d5c38a7e64bfa1b6582ab6e104a13a4f00"
    sha256 cellar: :any,                 x86_64_linux:  "129c9b1bea16336b37f8f89dc550ef03367dd75dd671748ea4a61643399a413a"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "42", shell_output("#{bin}/numfacts 42")
  end
end
