# frozen_string_literal: true

class Lull < Formula
  desc "Painted screensavers lit by the real sun and moon"
  homepage "https://github.com/wlkr-si/lull"
  url "https://github.com/wlkr-si/lull/releases/download/v0.3.0/Lull-macos-arm64.tar.gz"
  sha256 "e5c4dde81122c44c32eb1b0dc337d3a7f0663a7b19fa9c6b53f9fa1596aa0e6f"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    (prefix/"Lull.app").install "Contents"
    bin.install_symlink prefix/"Lull.app/Contents/MacOS/Lull" => "lull"
  end

  def caveats
    <<~EOS
      Start it, then have it open whenever you sign in:
        lull start
        lull login on
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lull --version").strip
  end
end
