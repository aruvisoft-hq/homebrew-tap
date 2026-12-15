cask "aruvisoft-jiggler" do
  version "2.8.0"
  sha256 "9d4bcccd20d9a6f62952f42d0d37cdedc332761f70a0264919b0ad69bd065181"

  url "https://aruvisoft.in/assets/Jiggler-#{version}.dmg"
  name "Jiggler"
  desc "Prevents the system from sleeping without simulated mouse movement"
  homepage "https://aruvisoft.in/#jiggler"

  livecheck do
    url :homepage
    regex(/Jiggler[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: ">= :ventura"

  app "Jiggler.app"

  zap trash: [
    "~/Library/Application Support/Jiggler",
    "~/Library/Caches/com.jiggler.app",
    "~/Library/HTTPStorages/com.jiggler.app",
    "~/Library/Preferences/com.jiggler.app.plist",
    "~/Library/Saved Application State/com.jiggler.app.savedState",
  ]
end
