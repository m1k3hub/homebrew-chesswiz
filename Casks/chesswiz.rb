cask "chesswiz" do
  version "1.0.0-beta.6"
  sha256 "045913499183b7e42f7ff95789762c9c0c1b582924c629d8e76e8ba345f60639"

  url "https://github.com/m1k3hub/chesswiz/releases/download/v#{version}/Chesswiz-1.0-beta6-macos-universal.dmg",
      verified: "github.com/m1k3hub/chesswiz/"
  name "Chesswiz"
  desc "Free offline chess database, unlimited Stockfish Game Review, and study assistant"
  homepage "https://chesswizapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Chesswiz.app"

  zap trash: [
    "~/.chesswiz",
    "~/Library/Application Support/Chesswiz",
    "~/Library/Preferences/org.chesswiz.Chesswiz.plist",
  ]
end
