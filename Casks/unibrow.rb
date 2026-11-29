cask "unibrow" do
  version "0.4.0"
  sha256 "baebc95b5641c29033901441ed14fe7282dc9ab4ae13c6e48b253298e042d0b9"

  url "https://github.com/andriitk/cc-unibrow/releases/download/v#{version}/Unibrow.zip"
  name "Unibrow"
  desc "Approve Claude Code permission prompts from the MacBook notch"
  homepage "https://github.com/andriitk/cc-unibrow"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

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
