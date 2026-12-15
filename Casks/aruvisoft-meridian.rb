cask "aruvisoft-meridian" do
  version "1.0.2"
  sha256 "dca4d118e175ee8c7f33530f2c9a56e5cd51769e0fd5f700c35b43d9b2def974"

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
