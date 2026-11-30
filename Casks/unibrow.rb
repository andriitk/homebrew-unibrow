cask "unibrow" do
  version "0.4.6"
  sha256 "6430470f1d0254ee416b7c0b346b7dd626489d125c4096910ef1d59928c35727"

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

  # Takes Unibrow's hooks out of Claude Code's settings before the app goes.
  uninstall early_script: {
              executable:   "#{appdir}/Unibrow.app/Contents/MacOS/Unibrow",
              args:         ["disconnect"],
              must_succeed: false,
            },
            quit:         "dev.andriitk.unibrow"

  zap trash: [
    "~/Library/Application Support/cc-unibrow",
    "~/Library/Logs/cc-unibrow-bootstrap.log",
    "~/Library/Preferences/dev.andriitk.unibrow.plist",
  ]

  caveats <<~EOS
    Open Unibrow once. It offers to connect Claude Code (it adds its hooks to
    ~/.claude/settings.json and keeps a copy of the file); after that,
    permission prompts show in the notch. Uninstalling with Homebrew removes
    the hooks again.
  EOS
end
