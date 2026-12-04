cask "chesswiz" do
  version "1.0.0-beta.5"
  sha256 "5bff49ed09a829e350faa99026d3530cc8643d96ce86d84e29fbc5df7c1918bd"

  url "https://github.com/m1k3hub/chesswiz/releases/download/v#{version}/Chesswiz-1.0-beta5-macos-universal.dmg",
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
