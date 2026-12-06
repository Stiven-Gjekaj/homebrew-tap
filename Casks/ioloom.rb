# scripts/packaging/manifests.js in the IOloom repository writes this file from the
# SHA256SUMS of the release. Change the script, and not this file.
cask "ioloom" do
  arch arm: "-ARM"

  version "1.2.0"
  sha256 arm:   "04cc7a1b17ceeac513197ba642e26ee38d244ee37871013eaf159480904aa401",
         intel: "3b55753ae8f13b80b6d2b6374a56d8324fd5aabd6ea373307c402dba77f00a86"

  url "https://github.com/Stiven-Gjekaj/IOloom/releases/download/v#{version}/IOloom_#{version}#{arch}.dmg"
  name "IOloom"
  desc "PLC editor and simulator for courses, with electrical schematics"
  homepage "https://github.com/Stiven-Gjekaj/IOloom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "IOloom.app"

  zap trash: "~/Library/Application Support/IOloom"

  caveats <<~EOS
    No paid certificate signed IOloom, so macOS asks before it opens the
    app the first time. If macOS says that it cannot check the app, open
    System Settings, then Privacy & Security, and choose Open Anyway. Or take
    the mark off after the install:

      xattr -dr com.apple.quarantine #{appdir}/IOloom.app

    The projects stay where you save them. An uninstall does not remove them.
  EOS
end
