cask "sidesnap" do
  version "1.0.9"
  sha256 "ea83f494d662040df3573dcb1cbc51e121845de89a98b460d49f334f5d99ce83"

  url "https://sidesnap.typewellapp.workers.dev/updates/Sidesnap-#{version}.dmg"
  name "Sidesnap"
  desc "Keeps every screenshot on a shelf at the edge of the screen"
  homepage "https://sidesnap.typewellapp.workers.dev/"

  livecheck do
    url "https://sidesnap.typewellapp.workers.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sidesnap.app"

  uninstall quit: "app.sidesnap.mac"

  zap trash: [
    "~/Library/Application Support/Sidesnap",
    "~/Library/Caches/app.sidesnap.mac",
    "~/Library/HTTPStorages/app.sidesnap.mac",
    "~/Library/Preferences/app.sidesnap.mac.plist",
  ]
end
