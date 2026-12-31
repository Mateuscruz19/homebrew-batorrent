cask "batorrent" do
  version "5.0.0"
  sha256 "cfc38bef4894e3f6fd652d6cfbff72b2e2bc29b28debdb0047f0ae6083b33ed1"

  url "https://github.com/Mateuscruz19/BAT-Torrent/releases/download/v#{version}/BATorrent-macos-arm64.dmg"
  name "BATorrent"
  desc "Open-source BitTorrent client with VPN kill switch, anti-Xunlei, Tor, and 7 languages"
  homepage "https://github.com/Mateuscruz19/BAT-Torrent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"
  depends_on arch: :arm64

  app "BATorrent.app"

  # Ad-hoc codesigned (open-source project without Apple Developer ID).
  # Without this, Gatekeeper quarantines the app on first launch.
  caveats <<~EOS
    #{token} is ad-hoc signed. On first launch macOS may show a security warning.
    To allow it: System Settings → Privacy & Security → Open Anyway.
  EOS

  zap trash: [
    "~/Library/Application Support/BATorrent",
    "~/Library/Preferences/com.batorrent.app.plist",
    "~/Library/Saved Application State/com.batorrent.app.savedState",
  ]
end
