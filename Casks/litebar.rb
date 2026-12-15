cask "litebar" do
  version "1.5.3"
  sha256 "d4fc22564d0ee58fd6df6a5ac78f0d385f2b7c5f21e3a0197abcadd885351694"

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
