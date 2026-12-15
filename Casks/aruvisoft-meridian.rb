cask "aruvisoft-meridian" do
  version "1.0.3"
  sha256 "3bb9b0c1b040349fdf16f22c6aa5b52b2bc88bb7a93ed28b7db0d3a259109754"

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
