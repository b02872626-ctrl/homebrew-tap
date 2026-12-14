cask "sidesnap" do
  version "1.0.7"
  sha256 "6973b7833edce8de078c80aeeae15e7d50d357191d41d021feb4efb9e03122a0"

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
