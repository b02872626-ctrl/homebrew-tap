cask "sidesnap" do
  version "1.0.3"
  sha256 "463cdec699f12f5334a2249386a72cc13f5b0aa3b3133e4dcd540162ba30dc9f"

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
