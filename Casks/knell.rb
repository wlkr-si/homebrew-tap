cask "knell" do
  version "1.0.0"
  sha256 "1eed966c30763c7c5a0afdad1323762e731740096c18d382923f1a1a4d3a7de7"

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
