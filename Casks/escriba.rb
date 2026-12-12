cask "escriba" do
  version "1.2.0"
  sha256 "38174380130b6e7f6d607b33dcc320a34a2a87ff3eb3a30ed17266e4f7ba0516"

  url "https://github.com/emcifuentesc/escriba/releases/download/v#{version}/Escriba-#{version}.dmg"
  name "Escriba"
  desc "On-device speech-to-text for meetings, recordings and dictation"
  homepage "https://github.com/emcifuentesc/escriba"

  livecheck do
    url "https://github.com/emcifuentesc/escriba/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Escriba.app"

  uninstall quit: "com.emcifuentesc.Escriba"

  zap trash: [
    "~/Library/Application Support/Escriba",
    "~/Library/Caches/com.emcifuentesc.Escriba",
    "~/Library/HTTPStorages/com.emcifuentesc.Escriba",
    "~/Library/Preferences/com.emcifuentesc.Escriba.plist",
    "~/Library/Saved Application State/com.emcifuentesc.Escriba.savedState",
  ]
end
