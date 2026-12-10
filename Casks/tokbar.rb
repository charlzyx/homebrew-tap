cask "tokbar" do
  version "0.2.0"
  sha256 "7f17dee58a314132e008f47241257deab56008ffb96358b124cab7f28631952a"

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
