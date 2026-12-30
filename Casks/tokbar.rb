cask "tokbar" do
  version "0.4.0"
  sha256 "7f100e4e15cc3bdb9f094846e2347c3eca993fe3eaab1f86ebdb739f71495963"

  url "https://github.com/charlzyx/tokbar/releases/download/v#{version}/tokbar-#{version}.dmg"
  name "TokBar"
  desc "Native macOS menu bar token monitor & Cmd+K session search for 15 AI coding clients (Blood + Metal)"
  homepage "https://tokbar.litechao.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "TokBar.app"

  zap trash: [
    "~/Library/Caches/TokBar",
    "~/Library/Caches/agycount",
  ]
end
