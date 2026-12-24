cask "rangetrace" do
  version "1.1.3"
  sha256 "3dab7692c74e92dc620d851dec8740672468189dba030ed0672a8a09703ff0fd"

  url "https://rangetrace.app/releases/RangeTrace-#{version}.dmg"
  name "RangeTrace"
  desc "Dexcom Share glucose reading, trend and alerts in the menu bar"
  homepage "https://rangetrace.app/"

  livecheck do
    url "https://rangetrace.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "RangeTrace.app"

  zap trash: [
    "~/Library/Caches/com.skj.rangetrace",
    "~/Library/HTTPStorages/com.skj.rangetrace",
    "~/Library/Preferences/com.skj.rangetrace.plist",
  ]
end
