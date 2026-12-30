class Teatop < Formula
  desc "CPU, memory and GPU monitor for the terminal"
  homepage "https://github.com/grafael/teatop"
  url "https://github.com/grafael/teatop/archive/refs/tags/v3.0.2.tar.gz"
  sha256 "3e1a308c2fde7d3ba1f18e0d1ed2035932194cba80fdabe2f0d5eb5715bdd7ef"
  head "https://github.com/grafael/teatop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "teatop #{version}", shell_output("#{bin}/teatop -version")
  end
end
