cask "osskil" do
  version "0.2.0"
  sha256 "c6a7ab3406031493d2893432146e3d0f0666ed77d05d7813584aa17c2ebb72ce"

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
