cask "translatewindow" do
  version "1.6.13"

  on_arm do
    sha256 "91c96e0eeabc96ba1153e35061e8326672766403b88980c9cd7f959d09313056"

    url "https://release.bearchao.com/translate-window/updates/TranslateWindow-#{version}.dmg"
  end
  on_intel do
    sha256 "a82897bb80e1c4a3d71c4b5a71474b7b12bc06c38d26a2255bd33898de691884"

    url "https://release.bearchao.com/translate-window/updates/intel/TranslateWindow-Intel-#{version}.dmg"
  end

  name "TranslateWindow"
  name "小窗译"
  desc "AI translation for selected text, screenshots, and live windows"
  homepage "https://translatewindow.app/"

  livecheck do
    url "https://release.bearchao.com/translate-window/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "TranslateWindow.app"
end
