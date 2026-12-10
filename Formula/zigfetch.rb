class Zigfetch < Formula
  desc "Minimal neofetch/fastfetch like system information tool"
  homepage "https://github.com/utox39/zigfetch"
  url "https://github.com/utox39/zigfetch/archive/refs/tags/v0.32.1.tar.gz"
  sha256 "00fe91dcaa2b24bece828c2d7a79e16150180860278b8dfe4e800078f2f29fa6"
  license "MIT"

  depends_on "zig" => :build

  on_linux do
    depends_on "pciutils" => :build
  end

  def install
    args = std_zig_args(release_mode: :safe)

    if ENV["ZIGFETCH_ENABLE_RPM"]
      odie "ZIGFETCH_ENABLE_RPM is only supported on Linux" unless OS.linux?
      args << "-Denable-rpm"
    end

    system "zig", "build", *args
  end

  test do
    assert_path_exists bin/"zigfetch"
  end
end
