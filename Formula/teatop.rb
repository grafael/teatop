class Teatop < Formula
  desc "CPU, memory and GPU monitor for the terminal"
  homepage "https://github.com/grafael/teatop"
  url "https://github.com/grafael/teatop/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "REPLACE_WITH_SHA256"
  head "https://github.com/grafael/teatop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "teatop #{version}", shell_output("#{bin}/teatop -version")
  end
end
