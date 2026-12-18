class Numfacts < Formula
  desc "CLI for giving fun facts about numbers"
  homepage "https://github.com/mckernant1/numfacts"
  url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.4.tar.gz"
  sha256 "595ddc37d5bdb93d07e1a0a6da476abdf45b533c7a5f6b3381127ba3d9b2b8ef"

  bottle do
    root_url "https://github.com/mckernant1/numfacts/archive/refs/tags/v0.0.4.tar.gz"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9805a612001bacd78f08080da5a9a5da56d85d25f19323dc67e929e574c1e7d0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5947ab876af13f726fe6e6eefe91d29dfea20efb726e86561679f2cca24b8a28"
    sha256 cellar: :any,                 x86_64_linux:  "eb57f8d39a30881c7d43f06b9911b6403efbf2dc6407aa73b835446e02ce27d0"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    assert_match "42", shell_output("#{bin}/numfacts 42")
  end
end
