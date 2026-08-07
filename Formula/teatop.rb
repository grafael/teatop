class Teatop < Formula
  desc "CPU, memory and GPU monitor for the terminal"
  homepage "https://github.com/grafael/teatop"
  url "https://github.com/grafael/teatop/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "54bf52304738af11e394b6471da7c0622d36d41e4d73117b737c009bfd4d1987"
  head "https://github.com/grafael/teatop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "teatop #{version}", shell_output("#{bin}/teatop -version")
  end
end
