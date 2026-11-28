cask "iclip" do
  version "3.5.1"
  sha256 "c18a37240123a940aea12b9c3169795cfbefedb6dcfc8de9a9287bc9e2a74ca9"

  url "https://github.com/fanaruto/iClip/releases/download/v#{version}/iClip-macOS.dmg",
      verified: "github.com/fanaruto/iClip/"
  name "iClip"
  desc "Native Swift macOS clipboard manager with Liquid Glass UI, offline OCR and local encryption"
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
