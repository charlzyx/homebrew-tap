cask "tokbar" do
  version "0.2.1"
  sha256 "14535eef64f02d55e9a4fcd0c2922c2760dbc3544675745f99c1203ab451e12d"

  url "https://github.com/charlzyx/tokbar/releases/download/v#{version}/tokbar-#{version}.dmg"
  name "TokBar"
  desc "Native macOS menu bar token monitor & Cmd+K session search for 15 AI coding clients"
  homepage "https://tokbar.pages.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "TokBar.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/TokBar.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Caches/TokBar",
    "~/Library/Caches/agycount",
  ]
end
