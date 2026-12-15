cask "litebar" do
  version "1.5.4"
  sha256 "7a7e084bcf43c932195088c85491c70d0bddd239c2828cd0c6eaf7250b25b3e3"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar organizer and workspace utility"
  homepage "https://litebar.litechao.com"

  depends_on macos: :sequoia

  app "LiteBar.app"
  binary "#{appdir}/LiteBar.app/Contents/MacOS/LiteBar", target: "litebar"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-cr", "{{appdir}}/LiteBar.app"],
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
