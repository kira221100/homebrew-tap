cask "halo" do
  version "1.0.0"
  sha256 "ee4650d9ff1b8c5cfc282663a5f31ac73fc4ceb3c0b7f76dfb500d830cc97828"

  url "https://github.com/kira221100/halo-releases/releases/download/v#{version}/Halo-#{version}-universal.zip"
  name "Halo"
  desc "Native macOS Liquid Glass radial file & text action ring"
  homepage "https://github.com/kira221100/halo-releases"

  depends_on macos: ">= :sonoma"

  app "Halo.app"

  zap trash: [
    "~/Library/Preferences/io.github.kira221100.Halo.plist",
    "~/Library/Logs/Halo",
  ]

  caveats <<~EOS
    Halo requires macOS 14.0 or later (native Liquid Glass on macOS 26+).

    Halo is ad-hoc signed. If macOS Gatekeeper blocks opening it, install with:
      brew install --cask --no-quarantine kira221100/tap/halo
    or run:
      xattr -cr /Applications/Halo.app

    Optional permissions are requested only when you use a feature that needs them
    (Accessibility for Selected-Text Ring & live Hidden Files, Screen Recording for
    Screen OCR/Shot/GIF, Microphone & Speech Recognition for Voice Notes & Transcription,
    Full Disk Access for removing app leftovers).
  EOS
end
