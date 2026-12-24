# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands on every core, with Git's own flags and output"
  homepage "https://github.com/wlkr-si/bgit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.2.3/bgit-macos-arm64.tar.gz"
      sha256 "e10ad2797257adffcd38d9b37b486a660d43f6bfc7bf0e4ed927e7ee8dd704e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.2.3/bgit-linux-x86_64.tar.gz"
      sha256 "d88187b87749b502683ca22164e458b8035d81e55afa420605068c7ec24b1696"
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
