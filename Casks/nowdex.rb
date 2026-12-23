cask "nowdex" do
  version "1.6.1,282"
  sha256 "81c9cfeab4432aea59ef44fe4c066d88f30d49b2f177fa6e7e5623bc5e3bc06e"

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
