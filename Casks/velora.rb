cask "velora" do
  version "2.4.3"
  sha256 "641b4fb32d9f67ac9e22f7bad85c0b3208b569313efb6e0ac6cf17d93459b916"

  url "https://github.com/0x5446/velora/releases/download/v#{version}/Velora-#{version}-arm64.dmg"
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
