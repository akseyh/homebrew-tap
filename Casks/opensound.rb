cask "opensound" do
  version "0.1.0"
  sha256 "8ca7cb81cb63b8f335afd887780520bf660d1e5dc583b2acaceb4d09a9f27e1f"

  url "https://github.com/akseyh/open-sound/releases/download/v#{version}/OpenSound-#{version}.dmg"
  name "OpenSound"
  desc "Menü çubuğundan ses cihazı ve seviye kontrolü"
  homepage "https://github.com/akseyh/open-sound"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "OpenSound.app"

  zap trash: [
    "~/Library/Preferences/com.semsyilmaz.opensound.plist",
  ]
end
