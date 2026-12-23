cask "rex-boing-remote" do
  version "0.6.0"
  sha256 "c9b805ba0520a8eefbb5447ba8ba19abe346f21d25da302d366e8215dd4559e8"

  url "https://github.com/rexyrex/Rex-Boing-Remote/releases/download/v#{version}/Rex.Boing.Remote.zip"
  name "Rex Boing Remote"
  desc "Menu bar monitor for remote servers over SSH"
  homepage "https://github.com/rexyrex/Rex-Boing-Remote"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Rex Boing Remote.app"

  uninstall quit: "com.rexyrex.RexBoingRemote"

  zap trash: [
    "~/Library/Application Support/Rex Boing Remote",
    "~/Library/Preferences/com.rexyrex.RexBoingRemote.plist",
  ]
end
