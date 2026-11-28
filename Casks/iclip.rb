cask "iclip" do
  version "3.6.0"
  sha256 "322cb26b2c88cdd6702edab48837b486621c7245d129fe9de3aa5a310551bd96"

  url "https://github.com/fanaruto/iClip/releases/download/v#{version}/iClip-macOS.dmg",
      verified: "github.com/fanaruto/iClip/"
  name "iClip"
  desc "Native Swift macOS clipboard manager with Liquid Glass UI, edge docking, offline OCR and local encryption"
  homepage "https://app.webfooo.com/iClip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "iClip.app"

  zap trash: [
    "~/Library/Application Support/iClip",
    "~/Library/Preferences/com.iclip.clipboard.plist",
    "~/Library/Caches/com.iclip.clipboard",
  ]
end
