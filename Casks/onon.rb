cask "onon" do
  version "0.14.21"
  sha256 "acb7161eacb59fb02fbc556ddf16e396cff618ddac1fee29c64e49a77158d839"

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
