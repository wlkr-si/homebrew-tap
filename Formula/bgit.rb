# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands, with big reads split between your cores"
  homepage "https://github.com/wlkr-si/bgit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.4.1/bgit-macos-arm64.tar.gz"
      sha256 "f4ce0f0a004d122d25ef307d5768ab344138a5c9c5d3becb2f3e004ade2b7aa8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.4.1/bgit-linux-x86_64.tar.gz"
      sha256 "efe2587ed158d42f3193c095991d0148651fc20016a925589b6b8a32db115c9d"
    end
  end

  def install
    bin.install "bgit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgit --version")
    system bin/"bgit", "init", "."
    assert_path_exists testpath/".git/HEAD"
  end
end
