cask "turnout-code" do
  version "0.1.0-20261227.1-16ef9f8"
  sha256 "3ba9998109c93365703c970849d3581f08b740f4a08f73ea9a6926605fa83eae"

  url "https://github.com/d-513/TurnoutCode/releases/download/macos-\#\{version\}/TurnoutCode-\#\{version\}-arm64.dmg",
      verified: "github.com/d-513/TurnoutCode/"
  name "Turnout Code"
  desc "Self-hosted control plane for coding agents"
  homepage "https://github.com/d-513/TurnoutCode"

  livecheck do
    url "https://github.com/d-513/TurnoutCode/releases"
    regex(/^macos-(\d+(?:\.\d+)+-\d+\.\d+-[0-9a-f]+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Turnout Code.app"
  binary "#{appdir}/Turnout Code.app/Contents/MacOS/turnout"
  binary "#{appdir}/Turnout Code.app/Contents/MacOS/turnoutd"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Turnout Code.app"],
                   must_succeed: false
  end

  uninstall quit: "dev.turnout.code"

  zap trash: [
    "~/Library/Application Support/dev.turnout.code",
    "~/Library/Caches/dev.turnout.code",
    "~/Library/HTTPStorages/dev.turnout.code",
    "~/Library/LaunchAgents/dev.turnout.code.plist",
    "~/Library/LaunchAgents/dev.turnout.node.plist",
    "~/Library/Preferences/dev.turnout.code.plist",
    "~/Library/Saved Application State/dev.turnout.code.savedState",
    "~/Library/WebKit/dev.turnout.code",
    "~/.config/turnout",
    "~/.local/state/turnout",
  ]

  caveats <<~EOS
    This rolling build is ad-hoc signed (not Apple-notarized), so Homebrew cleared
    com.apple.quarantine on Turnout Code.app after install.

    `turnout` and `turnoutd` are linked on PATH from inside the app bundle so the
    CLI, daemon, and desktop app always stay on the exact same build.
    To run the node as a background LaunchAgent, run:
      turnoutd join <hub-url> --join-token <token>
  EOS
end
