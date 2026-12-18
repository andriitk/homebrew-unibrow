cask "unibrow" do
  version "1.0.0"
  sha256 "a362468be094827acb65d9b2243309255c21803112a8f53d3a87db84cdcec83b"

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
