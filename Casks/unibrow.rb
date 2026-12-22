cask "unibrow" do
  version "1.0.1"
  sha256 "0d8c49e16154a5b5a524d639d7e2ecb5ba66b9daed847e7d71b15400d8923684"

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

  # Takes Unibrow's hooks out of Claude Code's settings before the app goes. Homebrew runs this on upgrades
  # too: run by Homebrew, disconnect leaves a note and the app's next start connects again.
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
    Upgrading keeps them; uninstalling with Homebrew removes them again.
  EOS
end
