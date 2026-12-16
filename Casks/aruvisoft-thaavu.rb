cask "aruvisoft-thaavu" do
  version "1.0.0"
  sha256 "998558f6de3ab99c7b866fe8cc5f26d89ce11f73824285bce6325a16b8fd14e8"

  url "https://aruvisoft.in/assets/Thaavu-#{version}.dmg"
  name "Thaavu"
  desc "Window switcher that puts your previous and likely next windows first"
  homepage "https://aruvisoft.in/thaavu"

  livecheck do
    url :homepage
    regex(/Thaavu[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sonoma

  app "Thaavu.app"

  zap trash: [
    "~/Library/Application Support/com.thaavu.app",
    "~/Library/Caches/com.thaavu.app",
    "~/Library/HTTPStorages/com.thaavu.app",
    "~/Library/Preferences/com.thaavu.app.plist",
    "~/Library/Saved Application State/com.thaavu.app.savedState",
  ]
end
