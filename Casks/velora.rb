cask "velora" do
  version "2.1.0"
  sha256 "f77ea5017b56f3560cfc517ee960925fc884f6202d9f4c7081f439ef53f0622b"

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
