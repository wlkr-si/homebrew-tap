cask "shatter" do
  version "0.0.25"
  sha256 "39dee87c8392a453b6a8d715dc68e96cf881056b170462d6cdfcb7329b3029d2"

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
