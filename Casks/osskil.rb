cask "osskil" do
  version "0.2.1"
  sha256 "d91c5c31a4f95596cc56b1616637e3baeb24d37a87369f20935a9c9bf71014da"

  url "https://github.com/Aethar01/osskil/releases/download/v#{version}/Osskil-arm64.dmg"
  name "Osskil"
  desc "Local real-time speech-to-text for macOS"
  homepage "https://github.com/Aethar01/osskil"

  livecheck do
    url :url
    strategy :github_latest
  end

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Osskil.app"]
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Osskil.app"

  zap trash: [
    "~/Library/Application Support/Osskil",
    "~/Library/Preferences/com.osskil.app.plist",
  ]
end
