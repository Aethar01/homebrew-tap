cask "onon" do
  arch arm: "arm64", intel: "amd64"

  version "0.14.21"
  sha256 arm:   "acb7161eacb59fb02fbc556ddf16e396cff618ddac1fee29c64e49a77158d839",
         intel: "c3302e4e62cd8f73d459b4102599532c9c65766dae610b3ba964f39a5636790e"

  on_arm do
    depends_on macos: :tahoe
  end
  on_intel do
    depends_on macos: :sequoia
  end

  url "https://github.com/Aethar01/onon/releases/download/#{version}/onon-#{version}-darwin-#{arch}.dmg"
  name "onon"
  desc "Quiet reader for the keyboard"
  homepage "https://ononreader.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
