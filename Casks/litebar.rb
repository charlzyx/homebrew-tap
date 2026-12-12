cask "litebar" do
  version "1.1.0"
  sha256 "39e60dd0a4d8876be4f6102607947f1d7f6d28fa6b789f180337453bc8acf49a"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar & workspace utility"
  homepage "https://litebar.litechao.com"

  app "LiteBar.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/LiteBar.app"]
  end

  zap trash: [
    "~/Library/Application Support/LiteBar",
  ]
end
