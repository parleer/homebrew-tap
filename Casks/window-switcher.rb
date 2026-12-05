cask "window-switcher" do
  version "0.4.4"
  sha256 "fb4ad99f1a8df23e27a69241dc5277a807f9282ce9816fde8877233b64052096"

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
