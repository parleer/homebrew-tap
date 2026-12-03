cask "window-switcher" do
  version "0.4.2"
  sha256 "841b1050d5f088eb7cd40329695e32f6372551e806a3e9273f562866e712bf2f"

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
