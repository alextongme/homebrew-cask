cask "count-tongulas-eye-break" do
  version "0.16.1"
  sha256 "4146bb1adb105b801cee2d75c75c9c57b15533a2a964136918cd97a9a1ce22f8"

  url "https://github.com/alextongme/count-tongulas-eye-break-releases/releases/download/v#{version}/CountTongulasEyeBreak-#{version}.zip"
  name "Count Tongula's Eye Break"
  desc "Menu bar app that reminds you to rest your eyes using the 20-20-20 rule"
  homepage "https://github.com/alextongme/count-tongulas-eye-break-releases"

  app "Count Tongula's Eye Break.app"

  postflight do
    # Launch the app (sets up LaunchAgent on first run)
    system_command "open", args: ["#{appdir}/Count Tongula's Eye Break.app"]
  end

  uninstall launchctl: "com.counttongula.eyebreak",
            quit:      "com.counttongula.eyebreak"

  zap trash: [
    "~/Library/Application Support/CountTongula",
    "~/Library/LaunchAgents/com.counttongula.eyebreak.plist",
    "~/Library/Preferences/com.counttongula.eyebreak.plist",
  ]
end
