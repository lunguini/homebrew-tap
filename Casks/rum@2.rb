cask "rum@2" do
	version "2.0.0-beta.4"
	sha256 "a04b387c2abccdf969a855579deeb70b8d81b58256ef2e28397f5ea182ea56a4"

	url "https://github.com/lunguini/rum/releases/download/v#{version}/Rum.zip"
	name "Rum (v2)"
	desc "Wine wrapper for running Windows apps on macOS"
	homepage "https://github.com/lunguini/rum"

	conflicts_with cask: ["rum", "rum@1"]
	depends_on macos: ">= :sequoia"
	depends_on arch: :arm64

	app "Rum.app"

	postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Rum.app"]
  end

	# Installs from before 2.0.0-beta.2 keep their data under com.adrianlungu.rum.
	zap trash: [
		"~/Library/Application Support/com.lunguini.rum",
		"~/Library/Caches/com.lunguini.rum",
		"~/Library/Containers/com.lunguini.rum",
		"~/Library/Logs/com.lunguini.rum",
		"~/Library/Preferences/com.lunguini.rum.plist",
		"~/Library/Application Support/com.adrianlungu.rum",
		"~/Library/Caches/com.adrianlungu.rum",
		"~/Library/Containers/com.adrianlungu.rum",
		"~/Library/Logs/com.adrianlungu.rum",
		"~/Library/Preferences/com.adrianlungu.rum.plist",
	]
end
