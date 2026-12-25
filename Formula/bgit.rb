# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands on every core, with Git's own flags and output"
  homepage "https://github.com/wlkr-si/bgit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.3.0/bgit-macos-arm64.tar.gz"
      sha256 "3985e4c04abd3b4b47defb1802447288f2be9afc3e2147a0cd547d9a7ef5ebc7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.3.0/bgit-linux-x86_64.tar.gz"
      sha256 "2bc1c292be7063fd11fde803659ba2a8f73e4d81d89a74c081b2a3ad359f5606"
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
