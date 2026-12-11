cask "hongxingkanakan" do
  version "1.0.0"
  sha256 "ca20893c36eb6594a7aa5ace0ea153f385d7a5a5e42cdf3b72d6a5bf478c2f5c"

  url "https://github.com/SparkLeeGo/hongxingkanakan/releases/download/v#{version}/hongxingkanakan-#{version}.dmg"
  name "红星看看"
  desc "全格式文件查看器：图片 / 视频 / 音频 / PDF / Office / Markdown"
  homepage "https://github.com/SparkLeeGo/hongxingkanakan"

  depends_on macos: ">= :sonoma"

  app "红星看看.app"

  caveats <<~EOS
    红星看看使用自签名证书分发（非 App Store）。
    Homebrew 安装已自动移除隔离属性，可直接打开。

    截图/录屏功能需要授权：
      系统设置 → 隐私与安全性 → 屏幕录制 → 勾选「红星看看」→ 重启应用
  EOS
end
