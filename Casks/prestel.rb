cask "prestel" do
  version "0.2"
  sha256 "ea0443d7cf45523f0b0d871635ae87eb4be1c66ae9d5e65203637974fa34803f"

  url "https://github.com/willisesquivel/prestel/releases/download/v#{version}/Prestel-#{version}.dmg"
  name "Prestel"
  desc "Terminal with sidebar tabs and a built-in Git review panel"
  homepage "https://prestel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Prestel.app"

  zap trash: [
    "~/Library/Application Support/Prestel",
    "~/Library/Caches/io.github.willisesquivel.Prestel",
    "~/Library/HTTPStorages/io.github.willisesquivel.Prestel",
    "~/Library/Preferences/io.github.willisesquivel.Prestel.plist",
    "~/Library/Saved Application State/io.github.willisesquivel.Prestel.savedState",
  ]
end
