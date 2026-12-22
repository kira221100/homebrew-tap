cask "volwin" do
  version "1.0.0"
  sha256 "98b1b069c7a80a4b0857500daa8c74ff39d6032427593a9016e05acef4682e4c"

  url "https://github.com/kira221100/volwin/releases/download/v#{version}/VolWin-#{version}-universal.zip"
  name "VolWin"
  desc "Native macOS floating per-app volume mixer with Liquid Glass studio faders"
  homepage "https://github.com/kira221100/volwin"

  depends_on macos: ">= :sonoma"

  app "VolWin.app"

  zap trash: [
    "~/Library/Preferences/io.github.kira221100.VolWin.plist",
  ]

  caveats <<~EOS
    VolWin requires macOS 14.2 or later (native Liquid Glass on macOS 26+).

    VolWin is ad-hoc signed. If macOS Gatekeeper blocks opening it, install with:
      brew install --cask --no-quarantine kira221100/tap/volwin
    or run:
      xattr -cr /Applications/VolWin.app

    To adjust volume levels for individual apps, grant Screen & System Audio Recording access in:
      System Settings → Privacy & Security → Screen & System Audio Recording → VolWin
  EOS
end
