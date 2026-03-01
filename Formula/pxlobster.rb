class Pxlobster < Formula
  desc "Command-line host tool for PXLogic logic analyzers"
  homepage "https://github.com/molqzone/pxlobster"
  url "https://github.com/molqzone/pxlobster/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "6b3d3a494e3fe9dfa5c670a1b463b5ab62ad3912958cbb39243a00ef17133817"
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
