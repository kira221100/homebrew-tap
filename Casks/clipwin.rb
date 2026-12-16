cask "clipwin" do
  version "1.1.0"
  sha256 "96aa4674a0544e453dc25efc0eeafbf1c366ef12d76a9ebd537b5b2996d8beba"

  url "https://github.com/kira221100/clipwin/releases/download/v#{version}/ClipWin-#{version}-universal.zip"
  name "ClipWin"
  desc "Fast native macOS floating clipboard manager & emoji picker"
  homepage "https://github.com/kira221100/clipwin"

  depends_on macos: ">= :sonoma"

  app "ClipWin.app"

  zap trash: [
    "~/Library/Application Support/ClipWin",
    "~/Library/Preferences/io.github.kira221100.ClipWin.plist",
  ]

  caveats <<~EOS
    ClipWin is ad-hoc signed. If macOS Gatekeeper blocks opening it, install with:
      brew install --cask --no-quarantine kira221100/tap/clipwin
    or run:
      xattr -cr /Applications/ClipWin.app

    To enable auto-paste when selecting clips or emojis, grant Accessibility permission in:
      System Settings → Privacy & Security → Accessibility → ClipWin
  EOS
end
