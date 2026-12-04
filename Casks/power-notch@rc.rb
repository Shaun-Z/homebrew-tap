cask "power-notch@rc" do
  version "0.2.1"
  sha256 "43d5295482ff740e3e04baab4c037a3bcbfc2edab93b75699b616b59b0a8636d"
  url "https://github.com/Shaun-Z/power.notch/releases/download/v0.2.1/powerNotch.dmg"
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
  end

  uninstall quit: "com.powernotch.app"

  zap trash: [
    "~/Library/Application Scripts/com.powernotch.app/",
    "~/Library/Containers/com.powernotch.app/",
  ]
end
