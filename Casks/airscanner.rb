cask "airscanner" do
  version "1.0.0"
  sha256 "5b7cfe90a9e812969ba82122c9d6cec19fd354b16381f015bb99237901a0f01d"

  url "https://github.com/pandora0667/AirScanner/releases/download/v#{version}/AirScanner-#{version}-arm64.dmg"
  name "AirScanner"
  desc "Wi-Fi analyzer that uses only the built-in Wi-Fi hardware"
  homepage "https://github.com/pandora0667/AirScanner"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "AirScanner.app"

  zap trash: [
    "~/Library/Application Scripts/com.airscanner.app.widget",
    "~/Library/Application Support/AirScanner",
    "~/Library/Caches/AirScannerWidget",
    "~/Library/Containers/com.airscanner.app.widget",
    "~/Library/Preferences/com.airscanner.app.plist",
  ]
end
