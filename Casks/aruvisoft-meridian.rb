cask "aruvisoft-meridian" do
  version "1.0.0"
  sha256 "118e456045480ac47a510aa77a6cca972bfff0c69a1c6d085a9796af7943133f"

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
