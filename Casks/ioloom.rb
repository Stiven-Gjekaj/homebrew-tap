# scripts/packaging/manifests.js in the IOloom repository writes this file from the
# SHA256SUMS of the release. Change the script, and not this file.
cask "ioloom" do
  arch arm: "-ARM"

  version "0.9.0"
  sha256 arm:   "3c426826a45a487807cb37f2fda275a3b9fd24d5d20fb357f21ba72166a5d714",
         intel: "73d473b2f65c0a2a8330c295b00e114ac2c84ecded97a1696f7d1a6a55aa2a8b"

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
