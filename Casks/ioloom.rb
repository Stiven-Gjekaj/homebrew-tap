# scripts/packaging/manifests.js in the IOloom repository writes this file from the
# SHA256SUMS of the release. Change the script, and not this file.
cask "ioloom" do
  arch arm: "-ARM"

  version "1.3.0"
  sha256 arm:   "4aac9b77a254453e9c2aa05afce9fe5aa09163bde8bd021f6a13dc5ce1159a8c",
         intel: "5c7a5d8a250acf51ec510b727db59b4bf6eaf42cdb6703cebb3d5f019e4b450e"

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
