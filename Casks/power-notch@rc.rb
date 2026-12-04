cask "power-notch@rc" do
  version "0.2.2"
  sha256 "af5f2efd026741c0db278961f0c289b496100b77434e096ef095af1fbc91087f"
  url "https://github.com/Shaun-Z/power.notch/releases/download/v0.2.2/powerNotch.dmg"
  name "powerNotch RC"
  desc "powerNotch That Rocks (Release Candidate)"
  homepage "https://github.com/Shaun-Z/power.notch"
  livecheck do
    url :url
    strategy :github_latest
  end
  auto_updates true
  depends_on macos: :sequoia
  app "powerNotch.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/powerNotch.app"],
        must_succeed: false
    run "/usr/bin/pkill",
        args: ["-x", "PowerNotchWidgetsExtension"],
        must_succeed: false
  end

  uninstall quit: "com.powernotch.app"

  zap trash: [
    "~/Library/Application Scripts/com.powernotch.app/",
    "~/Library/Containers/com.powernotch.app/",
  ]
end
