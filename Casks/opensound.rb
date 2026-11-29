cask "opensound" do
  version "0.1.0"
  sha256 "afb86942205b7ff27dc94684e5b156710f705a718f12ba8e32f48849de56d1cd"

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
