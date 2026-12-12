cask "sidesnap" do
  version "1.0.6"
  sha256 "2de5a33e9df0b90959207bace7d8e9eb05576126e81e792c78b509b019d9c344"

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
