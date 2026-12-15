cask "aruvisoft-ottu" do
  version "1.0.5"
  sha256 "ce605a2ee8524fe5fdff4870fdc533b56e3df7757e83d3c995b7e0f7054acf03"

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
