cask "airscanner" do
  version "1.1.0"
  sha256 "b05168a073c044bc28998d5d8ab135b9656e9a54e9bf3c4d58ae1efc349f8e47"

  url "https://github.com/pandora0667/AirScanner/releases/download/v#{version}/AirScanner-#{version}-arm64.dmg"
  name "AirScanner"
  desc "Wi-Fi analyzer that uses only the built-in Wi-Fi hardware"
  homepage "https://github.com/pandora0667/AirScanner"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AirScanner.app"

  zap trash: [
    "~/Library/Application Scripts/com.airscanner.app.widget",
    "~/Library/Application Support/AirScanner",
    "~/Library/Caches/AirScannerWidget",
    "~/Library/Containers/com.airscanner.app.widget",
    "~/Library/Preferences/com.airscanner.app.plist",
  ]
end
