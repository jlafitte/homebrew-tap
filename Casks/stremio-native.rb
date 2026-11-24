cask "stremio-native" do
  version "2.1.3,28-214-1-b95c367467cf"
  sha256 "f0b346bdc55d2b1568fe5dd1c5aea7f102ab371b6843c7618be4af77085bdba1"

  url "https://dl.strem.io/apple/macos/release/Stremio-#{version.csv.first}-#{version.csv.second}.zip"
  name "Stremio Native"
  desc "Open-source media center (native macOS client)"
  homepage "https://www.stremio.com/"

  livecheck do
    url "https://dl.strem.io/apple/macos/source.xml"
    strategy :sparkle do |item|
      match = item.url.match(/Stremio[._-]v?(\d+(?:\.\d+)+)[._-](\d+.*?)\.zip/i)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  conflicts_with cask: "stremio"
  depends_on macos: :monterey

  app "Stremio.app"

  zap trash: [
    "~/Library/Application Support/com.stremio.pal",
    "~/Library/Application Support/stremio-server",
    "~/Library/Caches/com.stremio.pal",
    "~/Library/HTTPStorages/com.stremio.pal",
    "~/Library/Preferences/com.stremio.pal.plist",
    "~/Library/Saved Application State/com.stremio.pal.savedState",
    "~/Library/WebKit/com.stremio.pal",
  ]
end
