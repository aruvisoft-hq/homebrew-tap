cask "aruvisoft-thaavu" do
  version "1.0.0"
  sha256 "cf7fa0905da3247127383b7be01363d4e995d86187ffc550ce7bd88ae257f153"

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
