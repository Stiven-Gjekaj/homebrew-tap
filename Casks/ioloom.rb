# scripts/packaging/manifests.js in the IOloom repository writes this file from the
# SHA256SUMS of the release. Change the script, and not this file.
cask "ioloom" do
  arch arm: "-ARM"

  version "1.4.0"
  sha256 arm:   "1fe396a68fb26865a44e67958bfaded8c89674038770634690a118f74cfbeac1",
         intel: "7eb4c820e7a9244cb6926235aa28743eca6beaed353ec4f49011d77974bbc342"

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
