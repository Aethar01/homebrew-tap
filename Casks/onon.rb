cask "onon" do
  version "0.15.1"
  sha256 "45f778e01e13eccdcf7b3fe844d6477a2f0b984cae662b6bba8e606032ae80ad"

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
