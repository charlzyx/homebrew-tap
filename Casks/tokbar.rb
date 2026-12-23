cask "tokbar" do
  version "0.3.1"
  sha256 "8c1364620c6551447832daa86786d2a074fddfcebc4b3ad8b560834a2d84d4df"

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
