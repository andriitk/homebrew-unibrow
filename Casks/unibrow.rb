cask "unibrow" do
  version "0.4.4"
  sha256 "dec396796eb89f1d60ff911f768359534c391979a6bd24a248442e533778e21c"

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
