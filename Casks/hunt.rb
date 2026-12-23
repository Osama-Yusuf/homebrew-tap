cask "hunt" do
  version "1.9.31"
  sha256 "50fae5150c7819ff27434ee7b372d674e07682d7a2ec557754b8ba85b55bc6e8"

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
