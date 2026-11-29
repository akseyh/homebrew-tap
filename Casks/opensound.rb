cask "opensound" do
  version "0.1.0"
  sha256 "6b9bb61ad9ac71622bab4aeea5c790327ee3c3aefdc549f63819db11397ecc6c"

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
