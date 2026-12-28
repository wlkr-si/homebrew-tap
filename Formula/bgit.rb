# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands, with big reads split between your cores"
  homepage "https://github.com/wlkr-si/bgit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.4.2/bgit-macos-arm64.tar.gz"
      sha256 "ee2b6a1073515a4abdf6058592086e5ed6cb950eabe58f92630bd65f2660d0b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.4.2/bgit-linux-x86_64.tar.gz"
      sha256 "99918adad5fba5bf26eb6e7756a07c1827b653a6e9ab5b650ac5e31d6fcb51cb"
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
