cask "aruvisoft-ottu" do
  version "1.0.0"
  sha256 "939bbc39e2d6e488cccc71d19e788dfd6425e1a974a211532c25f6b3c79c1544"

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
