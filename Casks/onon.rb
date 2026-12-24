cask "onon" do
  version "0.15.2"
  sha256 "cbd11b336b73563cada7e8ff1d9be7128b7666577f09ba88364a5fdd01419316"

  url "https://github.com/Aethar01/onon/releases/download/#{version}/onon-#{version}-darwin-arm64.dmg"
  name "onon"
  desc "Quiet reader for the keyboard"
  homepage "https://ononreader.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "onon.app"
  binary "#{appdir}/onon.app/Contents/MacOS/onon"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/onon.app"]
  end

  zap trash: [
    "~/Library/Application Support/onon",
    "~/Library/Caches/onon",
  ]
end
