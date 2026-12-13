cask "nowdex" do
  version "1.5.7,270"
  sha256 "b895fdbb4adb4df86b2657998ec9870c4d3bc63320f4f7213502229a09843675"

  url "https://updates.nowdex.app/macos/Nowdex-#{version.csv.first}-#{version.csv.second}.zip"
  name "Nowdex"
  desc "Track Claude Code, Codex, Cursor and other AI coding usage limits"
  homepage "https://nowdex.app/mac/"

  livecheck do
    url "https://updates.nowdex.app/macos/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Nowdex.app"

  zap trash: [
    "~/Library/Application Scripts/group.org.randynamic.nowdex",
    "~/Library/Application Scripts/org.randynamic.nowdex",
    "~/Library/Application Scripts/org.randynamic.nowdex.widget",
    "~/Library/Containers/org.randynamic.nowdex",
    "~/Library/Containers/org.randynamic.nowdex.widget",
    "~/Library/Group Containers/group.org.randynamic.nowdex",
  ]
end
