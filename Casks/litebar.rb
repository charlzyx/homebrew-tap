cask "litebar" do
  version "1.6.3"
  sha256 "73928120e9400e8df69e354a036abbe7e0e47849929202b0fa75077a1d9c0bf8"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar organizer and workspace utility"
  homepage "https://litebar.litechao.com"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "LiteBar.app"
  binary "#{appdir}/LiteBar.app/Contents/MacOS/LiteBar", target: "litebar"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/LiteBar.app"],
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
