class Pxlobster < Formula
  desc "Command-line host tool for PXLogic logic analyzers"
  homepage "https://github.com/molqzone/pxlobster"
  url "https://github.com/molqzone/pxlobster/archive/refs/tags/v0.2.4.tar.gz"
  sha256 "6e64d21a70e0040b5276aded95d6a09c731a93c4d8bf18898cf7eff329ec3c78"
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
