cask "litebar" do
  version "1.1.0"
  sha256 "fc9d6855f0fa30b0379273dc3bc4de72a4fefcd49fb43fd278603cb880457d3c"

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
