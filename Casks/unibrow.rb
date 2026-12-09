cask "unibrow" do
  version "0.5.0"
  sha256 "426aeac4ad1ef03d24846ed90ad78ded7180c2cc3e069055fad8266ab96fe40b"

  url "https://github.com/andriitk/unibrow/releases/download/v#{version}/Unibrow.zip"
  name "Unibrow"
  desc "Approve Claude Code permission prompts from the MacBook notch"
  homepage "https://github.com/andriitk/unibrow"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Unibrow.app"
  # The unibrow command (docs/CLI.md): Homebrew links the launcher into its bin folder and removes the link again.
  binary "#{appdir}/Unibrow.app/Contents/Resources/bin/unibrow"

  # Takes Unibrow's hooks out of Claude Code's settings before the app goes.
  uninstall early_script: {
              executable:   "#{appdir}/Unibrow.app/Contents/MacOS/Unibrow",
              args:         ["disconnect"],
              must_succeed: false,
            },
            quit:         "dev.andriitk.unibrow"

  zap trash: [
    "~/Library/Application Support/Unibrow",
    "~/Library/Application Support/cc-unibrow",
    "~/Library/Logs/cc-unibrow-bootstrap.log",
    "~/Library/Preferences/dev.andriitk.unibrow.plist",
  ]

  caveats <<~EOS
    Open Unibrow once, or run "unibrow start" and "unibrow connect". Connect
    adds its hooks to Claude Code's settings (~/.claude/settings.json, or the
    folder CLAUDE_CONFIG_DIR names) and keeps a copy of the file; after that,
    permission prompts show in the notch. "unibrow help" lists the commands.
    Uninstalling with Homebrew removes the hooks again.
  EOS
end
