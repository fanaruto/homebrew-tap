cask "iclip" do
  version "3.6.3"
  sha256 "b019ae0ec0a79fcef47b83f5a9caa50344707ec1a851f5a6069c50aff352ce8c"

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
