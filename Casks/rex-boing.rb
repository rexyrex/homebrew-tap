cask "rex-boing" do
  version "1.6.1"
  sha256 "7432009258ca898a7ca2fa1865086c80789b9cb96e5a7e76c2daa650891bf242"

  url "https://github.com/rexyrex/Rex-Boing/releases/download/v#{version}/Rex.Boing.zip"
  name "Rex Boing"
  desc "Menu bar system monitor with an animated tyrannosaur"
  homepage "https://rexyrex.github.io/Rex-Boing/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Rex Boing.app"

  uninstall quit: "com.rexyrex.Zoomies"

  zap trash: "~/Library/Preferences/com.rexyrex.Zoomies.plist"
end
