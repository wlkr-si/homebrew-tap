cask "knell" do
  version "1.2.0"
  sha256 "a5f2d7f51c32cf564b84447a9a470f2e6b6e56b7906f4beac727e395def59dbd"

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
