cask "aruvisoft-meridian" do
  version "1.0.1"
  sha256 "d1305c9c1254ad32fb041d8af2606cafa4a7ebbf322b7303d5689478190251c0"

  url "https://aruvisoft.in/assets/Meridian-#{version}.dmg"
  name "Meridian"
  desc "World clock that plans meetings across time zones"
  homepage "https://aruvisoft.in/#meridian"

  livecheck do
    url :homepage
    regex(/Meridian[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :ventura

  app "Meridian.app"

  zap trash: [
    "~/Library/Application Support/com.meridian.app",
    "~/Library/Caches/com.meridian.app",
    "~/Library/HTTPStorages/com.meridian.app",
    "~/Library/Preferences/com.meridian.app.plist",
    "~/Library/Saved Application State/com.meridian.app.savedState",
  ]
end
