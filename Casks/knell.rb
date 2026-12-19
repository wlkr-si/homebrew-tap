cask "knell" do
  version "1.1.0"
  sha256 "93c6fd8060c928f4a926206d7eec87e5a6d2c2d7b8292a6b6d557a114e09b526"

  url "https://github.com/wlkr-si/knell/releases/download/v#{version}/Knell-#{version}-macos-arm64.zip"
  name "Knell"
  desc "Auto clicker that follows your pointer"
  homepage "https://wlkr.si/knell"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Knell.app"

  uninstall quit: "si.wlkr.knell"
end
