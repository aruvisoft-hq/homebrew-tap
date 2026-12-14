cask "aruvisoft-ottu" do
  version "1.0.1"
  sha256 "79b20149eef76baa6a026370aa8f89079c106a663f994c4436e5635c0dbb2566"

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
