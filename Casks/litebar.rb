cask "litebar" do
  version "1.6.0"
  sha256 "a5a2a205a05495ebf3814ca4a69f5402234d7a9121af5eb22bc5ba808c08fbc8"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar organizer and workspace utility"
  homepage "https://litebar.litechao.com"

  depends_on macos: :sequoia

  app "LiteBar.app"
  binary "#{appdir}/LiteBar.app/Contents/MacOS/LiteBar", target: "litebar"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/LiteBar.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/LiteBar",
    "~/Library/Preferences/com.litechao.LiteBar.plist",
    "~/Library/Caches/com.litechao.LiteBar",
    "~/Library/Caches/litebar",
    "~/Library/HTTPStorages/com.litechao.LiteBar",
  ]
end
