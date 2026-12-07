cask "power-notch@rc" do
  version "0.2.3"
  sha256 "0e9754193dedb5aa74ad706c369af3e21499d16cd243cb51c42b3980ce755f59"
  url "https://github.com/Shaun-Z/power.notch/releases/download/v0.2.3/powerNotch.dmg"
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
