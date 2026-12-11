cask "handyocr" do
  version "0.1.5"
  sha256 "4b6394b5cfa8015c9c402f191fecf775d0357aac1ae888df917483efea34b589"

  url "https://github.com/cdpath/homebrew-tap/releases/download/handyocr-v#{version}/HandyOCR-#{version}-arm64.zip"
  name "HandyOCR"
  desc "Mark text anywhere on screen with a highlighter to OCR and copy it"
  homepage "https://github.com/cdpath/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "HandyOCR.app"

  uninstall quit: "dev.liujingyi.handyocr"

  zap trash: [
    "~/Library/Application Support/HandyOCR",
    "~/Library/Preferences/dev.liujingyi.handyocr.plist",
  ]

  caveats <<~EOS
    HandyOCR 测试版没有经过 Apple 公证，第一次打开会被 macOS 拦下。
    在「系统设置 › 隐私与安全性」底部点「仍要打开」，之后就能正常打开。

    HandyOCR 常驻菜单栏，需要「屏幕与系统音频录制」权限；
    用双击修饰键触发时还需要「输入监控」权限。
  EOS
end
