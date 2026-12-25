cask "hunt" do
  version "1.9.33"
  sha256 "cf0b4070e739beef54703ce9585d56d1da855a3e5b5bd1d996022c9dcf0d08ad"

  url "https://github.com/Osama-Yusuf/hunt/releases/download/v#{version}/Hunt-#{version}-arm64.dmg"
  name "Hunt"
  desc "Dashboard for dev servers, ports, terminal sessions, containers and disk space"
  homepage "https://github.com/Osama-Yusuf/hunt"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hunt.app"

  zap trash: [
    "~/Library/Application Support/Hunt",
    "~/Library/Caches/com.hunt.desktop",
    "~/Library/HTTPStorages/com.hunt.desktop",
    "~/Library/Preferences/com.hunt.desktop.plist",
    "~/Library/Saved Application State/com.hunt.desktop.savedState",
    "~/Library/WebKit/com.hunt.desktop",
  ]
end
