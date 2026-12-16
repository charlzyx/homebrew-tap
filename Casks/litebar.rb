cask "litebar" do
  version "1.5.9"
  sha256 "290b5a7fd9848397f37e43c304071277891833c514e8925b8f5d29a7eaf6d6fd"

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
