cask "knell" do
  version "1.1.1"
  sha256 "694a949b6a78c75da6fc26482f26f23033bd54bc116374207297dbb9bfdd2da3"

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
