cask "snaphaven-server" do
  version "1.1.20"
  sha256 "216c8644d7bb8f3d4cbc453b5977169db903e93ef855bd38eccaf0ca3989f1f5"

  url "https://github.com/jonricha/snaphaven-server/releases/download/v#{version}/SnapHavenServer-macOS.tar.gz",
      verified: "github.com/jonricha/snaphaven-server/"
  name "SnapHaven Server"
  desc "Self-hosted, mTLS-secured local Wi-Fi photo and video backup server"
  homepage "https://snaphaven.app"

  depends_on macos: ">= :ventura"

  app "SnapHaven Server.app"

  uninstall quit:      "app.snaphaven.server",
            launchctl: "app.snaphaven.server"

  zap trash: [
    "~/Library/Application Support/SnapHaven",
    "~/Library/LaunchAgents/app.snaphaven.server.plist",
  ]

  caveats <<~EOS
    SnapHaven Server is currently not notarized with Apple. If macOS Gatekeeper
    blocks opening the app, clear the quarantine attribute with:
      xattr -cr "/Applications/SnapHaven Server.app"
  EOS
end
