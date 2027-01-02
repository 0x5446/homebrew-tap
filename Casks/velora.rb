cask "velora" do
  version "3.0.0"
  sha256 "bbd0b3eeb5b69f3fd2b212373de111a2b150260d9d6ee556c7ad044fcdda9f23"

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
