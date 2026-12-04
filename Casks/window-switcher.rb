cask "window-switcher" do
  version "0.4.3"
  sha256 "51afc1ca75a26b8e49323378ef3621a74b1530083e24b428562898dd5bdb5e2d"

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
