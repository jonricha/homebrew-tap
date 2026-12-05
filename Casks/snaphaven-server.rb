cask "snaphaven-server" do
  version "1.1.19"
  sha256 "80f6bd0053cfeabb78588cf96283df81d7d23ab2f375b366ae358475557cd15a"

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
