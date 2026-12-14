cask "escriba" do
  version "1.3.0"
  sha256 "c1294c0c798d072dfea04113b1e53c543d7d2dfc80c05828f86c797d1cd9c581"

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
