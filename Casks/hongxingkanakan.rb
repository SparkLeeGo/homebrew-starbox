cask "hongxingkanakan" do
  version "1.0.0"
  sha256 "8fe38e81cdbe9e7d38f53589e79042fe0a673520887789581e3708bca63c3958"

  # 下载地址：GitHub Releases 或官网直链
  # 发布时把 URL 换成真实地址，并更新上面的 sha256
  url "https://github.com/USERNAME/hongxingkanakan/releases/download/v#{version}/hongxingkanakan-#{version}.dmg"
  name "红星看看"
  desc "全格式文件查看器：图片 / 视频 / 音频 / PDF / Office / Markdown"
  homepage "https://github.com/USERNAME/hongxingkanakan"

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
