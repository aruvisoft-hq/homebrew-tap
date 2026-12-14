cask "aruvisoft-ottu" do
  version "1.0.3"
  sha256 "1a6422fad5de0f22daf08613afe61e2c7188d5184e0729ead00482901c2a9111"

  url "https://aruvisoft.in/assets/Ottu-#{version}.dmg"
  name "Ottu"
  desc "Clipboard manager that keeps secrets out of chat and AI apps"
  homepage "https://aruvisoft.in/#ottu"

  livecheck do
    url :homepage
    regex(/Ottu[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sonoma

  app "Ottu.app"

  zap trash: [
    "~/Library/Application Support/com.ottu.app",
    "~/Library/Caches/com.ottu.app",
    "~/Library/HTTPStorages/com.ottu.app",
    "~/Library/Preferences/com.ottu.app.plist",
    "~/Library/Saved Application State/com.ottu.app.savedState",
  ]
end
