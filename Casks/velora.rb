cask "velora" do
  version "2.6.1"
  sha256 "2193d40988e42ccf5d058c8914f3f2a01aee60182a43df163d6bcb7addd027a1"

  url "https://github.com/0x5446/velora-releases/releases/download/v#{version}/Velora-#{version}-arm64.dmg"
  name "Velora"
  desc "100% on-device voice dictation, polishing, and translation for Apple Silicon"
  homepage "https://velora.novabox.ai"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Velora.app"

  zap trash: [
    "~/Library/Application Support/Velora",
    "~/Library/Preferences/app.velora.mac.plist",
  ]
end
