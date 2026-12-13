cask "litebar" do
  version "1.3.0"
  sha256 "40b172e60c7d442e349119b5363af7b2da1097d35be265fc40832bafbc289395"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar organizer and workspace utility"
  homepage "https://litebar.litechao.com"

  app "LiteBar.app"
  binary "#{appdir}/LiteBar.app/Contents/MacOS/LiteBar", target: "litebar"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/LiteBar.app"]
  end

  zap trash: [
    "~/Library/Application Support/LiteBar",
  ]
end
