cask "velora" do
  version "2.1.1"
  sha256 "549baa39d8a506826c853800a9d18dbe522b9e9bc360ddc54d1ebba76f1cf30c"

  url "https://github.com/0x5446/velora/releases/download/v#{version}/Velora-#{version}-arm64.dmg"
  name "Velora"
  desc "100% on-device voice dictation, polishing, and translation for Apple Silicon"
  homepage "https://velora.novabox.ai"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Velora.app"

  zap trash: [
    "~/Library/Application Support/Velora",
    "~/Library/Preferences/app.velora.mac.plist",
  ]
end
