cask "hongxingkanakan" do
  version "1.0.0"
  sha256 "5fba2e751e92228d83467e6a92f80453578c4cb00384460f282ff2a3615b824f"

  # 下载地址：GitHub Releases 或官网直链
  url "https://github.com/SparkLeeGo/hongxingkanakan/releases/download/v#{version}/hongxingkanakan-#{version}.dmg"
  name "红星看看"
  desc "全格式文件查看器：图片 / 视频 / 音频 / PDF / Office / Markdown"
  homepage "https://github.com/SparkLeeGo/hongxingkanakan"

  # 最低系统版本
  depends_on macos: ">= :sonoma"

  app "红星看看.app"

  # 自签证书分发的说明
  caveats <<~EOS
    红星看看使用自签名证书分发（非 App Store）。

    Homebrew 安装已自动移除隔离属性，可以直接打开。

    如果截图/录屏功能没反应：
      系统设置 → 隐私与安全性 → 屏幕录制 → 勾选「红星看看」
      然后重启一次应用（macOS 要求授权后重启才生效）。

    升级后录屏权限可能需要重新授权一次，这是自签证书的限制。
  EOS
end
