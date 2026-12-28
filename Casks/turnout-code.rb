cask "turnout-code" do
  version "0.1.0-20261228.2-57e62ea"
  sha256 "14163187b5bec61f0a9b6a5c60d3e1c3fc6241df1cfb9ed1fd40376407f410a3"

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
