cask "popleap" do
  version "1.0.0"
  sha256 "2fbc5cbb942be1fee4d01333324b22bcaa7a1d7c4e5d28bac49722ba5d3cabaf"

  url "https://popleap.app/releases/PopLeap-v#{version}-macos.dmg",
      verified: "popleap.app/"
  name "PopLeap"
  desc "Native macOS menu bar organizer, capture, recording, clipboard & productivity toolkit"
  homepage "https://popleap.app/"

  livecheck do
    url "https://popleap.app/api/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "PopLeap.app"
  binary "#{appdir}/PopLeap.app/Contents/MacOS/PopLeap", target: "popleap"
  binary "#{appdir}/PopLeap.app/Contents/MacOS/PopLeap", target: "litebar"

  zap trash: [
    "~/Library/Application Support/PopLeap",
    "~/Library/Caches/app.popleap.PopLeap",
    "~/Library/Preferences/app.popleap.PopLeap.plist",
  ]
end
