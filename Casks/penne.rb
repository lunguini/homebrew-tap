# Written by Penne's release workflow. Do not edit.
cask "penne" do
  version "0.3.1"
  sha256 "5782e6ee8f612d8a15d889378c443f90a7952de13ad182e618793d7f505eb820"

  url "https://github.com/lunguini/penne/releases/download/v#{version}/Penne-#{version}.zip"
  name "Penne"
  desc "Review-first IDE for working with coding agents"
  homepage "https://github.com/lunguini/penne"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"
  depends_on formula: "neurosnap/tap/zmx" # terminals as sessions that outlast Penne

  app "Penne.app"
  binary "#{appdir}/Penne.app/Contents/MacOS/penne"

  # Signed ad hoc, not notarized: let it open without a Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Penne.app"]
  end

  zap trash: [
    "~/Library/Application Support/Penne",
    "~/Library/Preferences/com.adrianlungu.penne.plist",
    "~/Library/Saved Application State/com.adrianlungu.penne.savedState",
  ]
end
