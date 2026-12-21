cask "col" do
  version "3.6.0"
  sha256 "ab38bbeca7353826e1f7b22f6d26dd2997260ec50c2bf06763e4b6b54831c259"

  url "https://github.com/ruben4reall/col/releases/download/v#{version}/Col-#{version}.dmg"
  name "Col"
  desc "Dynamic Island for the MacBook notch"
  homepage "https://getcol.vercel.app/"

  livecheck do
    url "https://getcol.vercel.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Col.app"
  binary "#{appdir}/Col.app/Contents/Helpers/colctl"
  # The command's name before 2.0: scripts and hooks written for Islet still call it.
  binary "#{appdir}/Col.app/Contents/Helpers/colctl", target: "islet"

  uninstall quit: "ch.rubencatalao.islet"

  zap trash: [
    "~/Library/Application Support/Col",
    "~/Library/Application Support/Islet",
    "~/Library/Caches/ch.rubencatalao.islet",
    "~/Library/Caches/Col",
    "~/Library/Caches/Islet",
    "~/Library/HTTPStorages/ch.rubencatalao.islet",
    "~/Library/Preferences/ch.rubencatalao.islet.plist",
  ]
end
