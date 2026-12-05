# scripts/packaging/manifests.js in the IOloom repository writes this file from the
# SHA256SUMS of the release. Change the script, and not this file.
cask "ioloom" do
  arch arm: "-ARM"

  version "1.0.0"
  sha256 arm:   "d45f7838e509f5c2567d66407d07a58dc14f18f481b432f86e3e6d247e31b800",
         intel: "12a8f09609cbd37d40a4c908fae7f6413c6870fedc9affa8d8d51ff4c1791e28"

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
