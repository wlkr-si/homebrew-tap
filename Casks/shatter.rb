cask "shatter" do
  version "0.0.24"
  sha256 "2a7e651eab577be97ca3f612bf06e93e1f8c18c4177282d2560ca83cd241100a"

  url "https://github.com/wlkr-si/shatter/releases/download/v#{version}/Shatter-#{version}-macos-arm64.zip"
  name "Shatter"
  desc "Capture, annotate and share screenshots"
  homepage "https://wlkr.si/shatter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Shatter.app"
  binary "#{appdir}/Shatter.app/Contents/MacOS/Shatter", target: "shatter"

  uninstall quit: "si.wlkr.shatter"
end
