cask "litebar" do
  version "2.1.1"
  sha256 "1e5fa2fcb62ea30e6855a1c7ec42e61b66ea990a0882d387407bf26c29e7e75d"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar organizer and workspace utility"
  homepage "https://litebar.litechao.com"

  livecheck do
    url "https://litebar.litechao.com/api/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "LiteBar.app"
  binary "#{appdir}/LiteBar.app/Contents/MacOS/LiteBar", target: "litebar"

  zap trash: [
    "~/Library/Application Support/LiteBar",
    "~/Library/Preferences/com.litechao.LiteBar.plist",
    "~/Library/Caches/com.litechao.LiteBar",
    "~/Library/Caches/litebar",
    "~/Library/HTTPStorages/com.litechao.LiteBar",
  ]
end
