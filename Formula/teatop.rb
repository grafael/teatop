class Teatop < Formula
  desc "CPU, memory and GPU monitor for the terminal"
  homepage "https://github.com/grafael/teatop"
  url "https://github.com/grafael/teatop/archive/refs/tags/v3.0.1.tar.gz"
  sha256 "4941aa7bb789482e9286619c54ba631f069e11d9d6309b0e4831431f35cc9ba9"
  head "https://github.com/grafael/teatop.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "teatop #{version}", shell_output("#{bin}/teatop -version")
  end
end
