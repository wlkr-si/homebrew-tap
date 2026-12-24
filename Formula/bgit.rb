# frozen_string_literal: true

class Bgit < Formula
  desc "Git's everyday commands on every core, with Git's own flags and output"
  homepage "https://github.com/wlkr-si/bgit"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.2.1/bgit-macos-arm64.tar.gz"
      sha256 "258f0dad6254106923ea083c28cf18b2ca2568d8dc5976ab9ccd28d228abed2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wlkr-si/bgit/releases/download/v0.2.1/bgit-linux-x86_64.tar.gz"
      sha256 "bdf5593b706b24f4d12043c53b488d12b28cdc0ae639a503cb1a6111839c02f5"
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
