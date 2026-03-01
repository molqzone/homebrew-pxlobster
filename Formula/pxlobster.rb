class Pxlobster < Formula
  desc "Command-line host tool for PXLogic logic analyzers"
  homepage "https://github.com/molqzone/pxlobster"
  url "https://github.com/molqzone/pxlobster/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "73227683d74e725ce91769a168b48a269c1217461492e1548330626a8c681124"
  license "GPL-3.0-only"
  head "https://github.com/molqzone/pxlobster.git", branch: "main"

  depends_on "zig" => :build
  depends_on "libusb"

  def install
    system "zig", "build", "-Doptimize=ReleaseSafe", "--prefix", prefix
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/pxlobster --help")
  end
end
