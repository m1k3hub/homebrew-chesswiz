cask "chesswiz" do
  version "1.0.0-beta.4"
  sha256 "73c586b55802ce3d800c7e32df561620130bdf494c911207bd3a6ab6457976de"

  url "https://github.com/m1k3hub/chesswiz/releases/download/v#{version}/Chesswiz-1.0-beta4-macos-universal.dmg",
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
