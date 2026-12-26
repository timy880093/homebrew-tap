cask "screensylph" do
  version "1.0"
  # 取自該版 Release 的 SHA256SUMS；換版時版本、build 與 checksum 一起更新
  sha256 "1c75d6c89a33ab1146f41bc457304c3723a442a3f11cb6b0d06c0da093ecaa17"

  url "https://github.com/timy880093/screen-sylph/releases/download/v#{version}/ScreenSylph-#{version}-1-unnotarized.dmg"
  name "ScreenSylph"
  desc "Use MP4 videos as desktop wallpaper"
  homepage "https://github.com/timy880093/screen-sylph"

  depends_on macos: :sequoia

  app "ScreenSylph.app"

  # 更新與解除安裝前先結束 App；不宣告 zap，一般解除安裝保留設定與使用者影片
  uninstall quit: "local.timmy.mp4wallpaper"

  caveats <<~EOS
    此版本未經 Apple 公證，首次開啟會被 macOS 擋下。
    請到「系統設定 → 隱私權與安全性」，找到 ScreenSylph 的提示後按「強制打開」，並輸入登入密碼。
    每次更新後都需要重新執行一次這個步驟。
  EOS
end
