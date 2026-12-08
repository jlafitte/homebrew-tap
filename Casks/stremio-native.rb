cask "stremio-native" do
  version "2.1.4,29-215-1-3e58bf705fe2"
  sha256 "ad9b3b12523a3b3689b533c95094af8911180223656fbc944cecd029ba76404f"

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
