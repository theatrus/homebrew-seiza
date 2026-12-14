cask "seiza-mac" do
  version "0.10.6"
  sha256 "a6f70f71563c52f5c1b8f230c0380d62c5153b4f341b71b1d291346a7b6c685a"

  url "https://github.com/theatrus/seiza-mac/releases/download/v#{version}/Seiza-#{version}-universal.dmg"
  name "Seiza for Mac"
  desc "Native astronomy image viewer and plate solver"
  homepage "https://github.com/theatrus/seiza-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Seiza.app"

  # From 0.10.1 the app runs outside the sandbox; older releases kept
  # everything in the containers. The Seiza and fyi.Seiza.seiza support
  # folders are shared with other Seiza tools, so only the app's own
  # subfolders are removed.
  zap trash: [
    "~/Library/Application Scripts/fyi.seiza.mac",
    "~/Library/Application Scripts/fyi.seiza.mac.quicklook",
    "~/Library/Application Scripts/fyi.seiza.mac.thumbnail",
    "~/Library/Application Support/Seiza/CalibrationMasters",
    "~/Library/Application Support/Seiza/LiveStacks",
    "~/Library/Application Support/Seiza/Models",
    "~/Library/Caches/fyi.seiza.mac",
    "~/Library/Containers/fyi.seiza.mac",
    "~/Library/Containers/fyi.seiza.mac.quicklook",
    "~/Library/Containers/fyi.seiza.mac.thumbnail",
    "~/Library/HTTPStorages/fyi.seiza.mac",
    "~/Library/Preferences/fyi.seiza.mac.plist",
    "~/Library/Saved Application State/fyi.seiza.mac.savedState",
  ]
end
