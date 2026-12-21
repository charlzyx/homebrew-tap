cask "otpbar" do
  version "0.2.0"
  sha256 "858553915aa95f71ecddb2db7a1a5d009c711a3043c4225df60b11907c9fd75c"

  url "https://otpbar.litechao.com/releases/OtpBar-v#{version}-macos.zip"
  name "OtpBar"
  desc "Open-source local macOS menu bar & CLI for Email OTP, 2FA TOTP, and AI-safe credentials"
  homepage "https://otpbar.litechao.com"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "OtpBar.app"
  binary "#{appdir}/OtpBar.app/Contents/Helpers/otpbar"

  zap trash: [
    "~/Library/Application Support/OtpBar",
    "~/Library/Preferences/dev.otpbar.macos.plist",
    "~/Library/Caches/dev.otpbar.macos",
  ]
end
