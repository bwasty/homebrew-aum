class Aum < Formula
  desc "Terse command language for coding agents: CLI, harness, aumsh and am"
  homepage "https://bwasty.github.io/aum/"
  url "https://github.com/bwasty/aum/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "1a5e10587fb3455913b2bcb9d00decd20aa5932202fe5a696e59a9e0c3b97c9e"
  license "FSL-1.1-MIT"
  head "https://github.com/bwasty/aum.git", branch: "main"

  depends_on "rust" => :build

  def install
    %w[aum aumsh am].each do |crate|
      system "cargo", "install", *std_cargo_args(path: "rs/#{crate}")
    end
  end

  def caveats
    <<~EOS
      On macOS, aum ui needs AUM Desktop, built from desk/ in the repo.
      Place aum-desktop next to aum or on PATH. With the older v1.5.0 CLI,
      use the aum-desk binary. The renamed build also supports aum desktop.
      The phone app is served by `aum serve`.
    EOS
  end

  test do
    assert_match "aum skill", shell_output("#{bin}/aum version")
    assert_match "OK", shell_output("#{bin}/am expand ';s'")
  end
end
