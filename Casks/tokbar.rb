cask "tokbar" do
  version "0.3.0"
  sha256 "c5915e416668a8f7c3f1f372ba5786b3359c002ebb64b18b04f956b6b7e23f85"

  url "https://github.com/charlzyx/tokbar/releases/download/v#{version}/tokbar-#{version}.dmg"
  name "TokBar"
  desc "Native macOS menu bar token monitor & Cmd+K session search for 15 AI coding clients"
  homepage "https://tokbar.litechao.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "TokBar.app"

  zap trash: [
    "~/Library/Caches/TokBar",
    "~/Library/Caches/agycount",
  ]
end
