# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands on every core, with Git's own flags and output"
  homepage "https://github.com/wlkr-si/bgit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.2.2/bgit-macos-arm64.tar.gz"
      sha256 "4de57b0cfa348a82c5d9789180e7dd10b2402fae6cac6a8c9b67e3ec4b832729"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.2.2/bgit-linux-x86_64.tar.gz"
      sha256 "929e9017a63a3db457b4919f3ee86bbefd40dda656aeadb6ffa9b74de861709b"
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
