# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands, with big reads split between your cores"
  homepage "https://github.com/wlkr-si/bgit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.4.0/bgit-macos-arm64.tar.gz"
      sha256 "b61682071ae572508f3a61d0d239ae7b9e5a7799e1846c58394f3758319f3f3b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.4.0/bgit-linux-x86_64.tar.gz"
      sha256 "14bc28820cf3706216a57e80dd6e999ba2879fa2c8b3f13ba4d96304db8b0b1e"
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
