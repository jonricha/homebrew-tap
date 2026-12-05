class SnaphavenServer < Formula
  desc "Self-hosted, mTLS-secured local Wi-Fi photo and video backup server"
  homepage "https://snaphaven.app"
  url "https://github.com/jonricha/snaphaven-server/releases/download/v1.1.19/SnapHavenServer-macOS.tar.gz"
  version "1.1.19"
  sha256 "80f6bd0053cfeabb78588cf96283df81d7d23ab2f375b366ae358475557cd15a"
  license "MIT"

  depends_on :macos

  def install
    binary = if File.exist?("Contents/MacOS/snaphaven")
      "Contents/MacOS/snaphaven"
    else
      "SnapHaven Server.app/Contents/MacOS/snaphaven"
    end
    bin.install binary => "snaphaven-server"
  end

  service do
    run [opt_bin/"snaphaven-server", "--headless"]
    keep_alive true
    working_dir var
    log_path var/"log/snaphaven-server.log"
    error_log_path var/"log/snaphaven-server.log"
  end

  def caveats
    <<~EOS
      To start SnapHaven Server as a background service that starts automatically on login:
        brew services start snaphaven-server

      Once running, open the Web Dashboard at:
        http://localhost:50005

      Logs are written to:
        #{var}/log/snaphaven-server.log
    EOS
  end

  test do
    assert_path_exists bin/"snaphaven-server"
    assert_predicate bin/"snaphaven-server", :executable?
  end
end
