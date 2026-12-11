cask "litebar" do
  version "1.0.3"
  sha256 "c6517a74b9e78ac6c4592041624e51ee63394cd0ee4a071468345a8d67c23244"

  url "https://litebar.litechao.com/releases/LiteBar-v#{version}-macos.zip"
  name "LiteBar"
  desc "Lightweight native macOS menu bar icon manager"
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
