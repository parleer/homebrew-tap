cask "window-switcher" do
  version "0.1.0"
  sha256 "31ea84a4ad00098df94746c0e74267db0a10ea48eafb76815130e1f2f5befaf3"

  url "https://github.com/parleer/window-switcher/releases/download/v#{version}/WindowSwitcher-#{version}.dmg",
      verified: "github.com/parleer/window-switcher/"
  name "Window Switcher"
  desc "Keyboard-first switcher for every app and window on every Space"
  homepage "https://ryanparlee.com/window-switcher/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Window Switcher.app"

  uninstall quit: "com.flyinghippo.WindowSwitcher"

  zap trash: "~/Library/Preferences/com.flyinghippo.WindowSwitcher.plist"
end
