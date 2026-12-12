cask "escriba" do
  version "1.0.0"
  sha256 "27ebe937f75f897338a63257496d64b2bb8a3f60095ce2d6bcb56af0553fb461"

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
