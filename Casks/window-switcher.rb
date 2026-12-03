cask "window-switcher" do
  version "0.4.1"
  sha256 "a960c2f62dc664e1abcc83cbebe0ab28112b43d5df0f1522850a986087f135f3"

  url "https://github.com/parleer/window-switcher/releases/download/v#{version}/WindowSwitcher-#{version}.dmg"
  name "Window Switcher"
  desc "Keyboard-first switcher for every app and window on every Space"
  homepage "https://ryanparlee.com/window-switcher/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Window Switcher.app"

  uninstall quit: "com.flyinghippo.WindowSwitcher"

  zap trash: "~/Library/Preferences/com.flyinghippo.WindowSwitcher.plist"
end
