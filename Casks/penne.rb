# Written by Penne's release workflow. Do not edit.
cask "penne" do
  version "0.2.0"
  sha256 "6ecc78996256574d4cb95e00fd095e6691ffd30a73d3886823b2bfdd311a65c4"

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
