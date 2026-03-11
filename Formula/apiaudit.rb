class Apiaudit < Formula
  desc "Zero-config API route scanner and auditor"
  homepage "https://github.com/Saltrenis/APIAudit"
  url "https://github.com/Saltrenis/APIAudit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c9d90fb7bfb2f2a5b4f2f1aab14766c9df5cb1f7b33d5400fccd8e3da9d97f5d"
  license "MIT"
  head "https://github.com/Saltrenis/APIAudit.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./cmd/apiaudit"
  end

  test do
    assert_match "apiaudit", shell_output("#{bin}/apiaudit --help")
  end
end
