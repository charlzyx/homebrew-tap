cask "litebar" do
  version "1.0.0"
  sha256 "16eec77e8e43dfc11b3819bfad2c804fe2cb7d194890f55345f42279f8f37c92"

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
