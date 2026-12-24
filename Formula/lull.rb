# frozen_string_literal: true

class Lull < Formula
  desc "Painted screensavers lit by the real sun and moon"
  homepage "https://github.com/wlkr-si/lull"
  url "https://github.com/wlkr-si/lull/releases/download/v0.5.0/Lull-macos-arm64.tar.gz"
  sha256 "df4d92d43181b405dfcabdb091a1616cfd2698206c3001149d81da4b8f79ee90"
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
