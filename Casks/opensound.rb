cask "opensound" do
  version "0.1.0"
  sha256 "030a989fad645f16b9e7858230973ae57f58a6647b1db2d93f710ad562ab2d89"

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
    "~/Library/Preferences/io.github.akseyh.opensound.plist",
    "~/Library/Preferences/com.semsyilmaz.opensound.plist",
  ]
end
