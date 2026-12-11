cask "litebar" do
  version "1.0.2"
  sha256 "32f37a03beac3d776b9c11622a2d78993ea1a2c7aede23b1e906ae7b7923b0de"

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
