cask "aruvisoft-ottu" do
  version "1.0.2"
  sha256 "eab41b1940fb3f3c2b77510ce2ed51e26b9bce303d3fcd72070ad8decc9e512e"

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
